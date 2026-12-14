import json
import librosa
import torch
import torch.nn as nn
import torch.nn.functional as F

from transformers import WhisperModel, WhisperProcessor


# ============================================================
# Configuration
# ============================================================

MODEL_ID = "tarteel-ai/whisper-tiny-ar-quran"

MODEL_PATH = "ayah_full_model_v3.pt"
MAPPING_PATH = "ayah_class_mapping.json"

AUDIO_PATH = "audio_samples/100_10_1288978154.wav"

NUM_SEGMENTS = 4
TOP_K = 5


# ============================================================
# Model architecture
# ============================================================

class AyahClassifier(nn.Module):

    def __init__(self, num_classes):
        super().__init__()

        whisper = WhisperModel.from_pretrained(MODEL_ID)
        self.encoder = whisper.encoder

        # Replace FFN GELU with ReLU
        for layer in self.encoder.layers:
            layer.activation_fn = nn.ReLU()

        # Activation after conv1 and conv2 (used in encode() below)
        self.conv_activation = F.relu

        self.num_segments = NUM_SEGMENTS

        self.dropout = nn.Dropout(p=0.2)

        self.classifier = nn.Linear(
            384 * self.num_segments,
            num_classes
        )

    def encode(self, input_features):
        # Same steps as WhisperEncoder.forward in eval mode. Written out
        # because it calls GELU directly after the two convs.
        encoder = self.encoder

        x = self.conv_activation(encoder.conv1(input_features))
        x = self.conv_activation(encoder.conv2(x))
        x = x.permute(0, 2, 1) + encoder.embed_positions.weight

        for layer in encoder.layers:
            x = layer(x, attention_mask=None, layer_head_mask=None)[0]

        return encoder.layer_norm(x)

    def forward(self, input_features, valid_lengths):

        hidden = self.encode(input_features)

        pooled_features = []

        for i in range(hidden.size(0)):

            length = min(
                int(valid_lengths[i]),
                hidden.size(1)
            )

            # Exclude padded positions
            valid_hidden = hidden[i, :length, :]

            valid_hidden = (
                valid_hidden.transpose(0, 1)
                .unsqueeze(0)
            )

            # Four-segment temporal average pooling
            pooled = F.adaptive_avg_pool1d(
                valid_hidden,
                output_size=self.num_segments
            )

            pooled = pooled.transpose(1, 2).flatten()

            pooled_features.append(pooled)

        pooled_features = torch.stack(pooled_features)

        pooled_features = self.dropout(pooled_features)

        return self.classifier(pooled_features)


# ============================================================
# Main inference pipeline
# ============================================================

def main():

    device = torch.device(
        "cuda" if torch.cuda.is_available() else "cpu"
    )

    print("Device:", device)

    # Load class mapping
    with open(MAPPING_PATH, "r") as f:
        class_mapping = json.load(f)

    num_classes = len(class_mapping)

    print("Number of Ayah classes:", num_classes)

    # Load processor
    processor = WhisperProcessor.from_pretrained(MODEL_ID)

    # Initialize model
    model = AyahClassifier(num_classes).to(device)

    # Load trained weights
    model.load_state_dict(
        torch.load(
            MODEL_PATH,
            map_location=device,
            weights_only=True
        )
    )

    model.eval()

    print("Trained model loaded successfully.")

    # ========================================================
    # Audio preprocessing
    # ========================================================

    waveform, sr = librosa.load(
        AUDIO_PATH,
        sr=16000,
        mono=True
    )

    duration = len(waveform) / 16000

    print(f"Audio duration: {duration:.2f} seconds")

    # Calculate valid encoder time steps
    valid_length = (len(waveform) + 319) // 320
    valid_length = min(1500, max(1, valid_length))

    valid_lengths = torch.tensor([valid_length])

    # Generate Mel spectrogram
    features = processor(
        waveform,
        sampling_rate=16000,
        return_tensors="pt"
    ).input_features.to(device)

    print("Input shape:", features.shape)
    print("Valid encoder time steps:", valid_length)

    # ========================================================
    # Inference
    # ========================================================

    with torch.inference_mode():

        logits = model(features, valid_lengths)

        probabilities = torch.softmax(logits, dim=1)

        top_probs, top_indices = probabilities.topk(
            min(TOP_K, num_classes),
            dim=1
        )

    # ========================================================
    # Display predictions
    # ========================================================

    # Inference
    with torch.inference_mode():
        logits = model(features, valid_lengths)
        predicted_class = logits.argmax(dim=1).item()

    # Predicted Surah and Ayah
    prediction = class_mapping[str(predicted_class)]

    # Actual Surah and Ayah from filename
    filename = AUDIO_PATH.split("/")[-1]
    actual_surah = int(filename.split("_")[0])
    actual_ayah = int(filename.split("_")[1])

    # Display results
    print(f"Actual:    Surah {actual_surah}, Ayah {actual_ayah}")
    print(f"Predicted: Surah {prediction['surah']}, Ayah {prediction['ayah']}")


if __name__ == "__main__":
    main()