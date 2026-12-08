
import torch
import torch.nn as nn
import librosa
from transformers import WhisperModel, WhisperProcessor


# ==========================================
# Configuration
# ==========================================

MODEL_ID = "tarteel-ai/whisper-tiny-ar-quran"

MODEL_PATH = "surah_full_model.pt"

AUDIO_PATH = "audio_samples/100_10_1288978154.wav"

NUM_SURAHS = 114


# ==========================================
# Model Architecture
# ==========================================

class SurahClassifier(nn.Module):
    def __init__(self):
        super().__init__()

        whisper = WhisperModel.from_pretrained(MODEL_ID)

        self.encoder = whisper.encoder

        self.classifier = nn.Linear(384, NUM_SURAHS)

    def forward(self, input_features):

        # Whisper encoder
        hidden = self.encoder(
            input_features=input_features
        ).last_hidden_state

        # Temporal mean pooling
        pooled = hidden.mean(dim=1)

        # Classification
        logits = self.classifier(pooled)

        return logits


# ==========================================
# Inference
# ==========================================

def main():

    device = torch.device(
        "cuda" if torch.cuda.is_available() else "cpu"
    )

    print("Device:", device)

    # Load processor
    processor = WhisperProcessor.from_pretrained(MODEL_ID)

    # Initialize model
    model = SurahClassifier().to(device)

    # Load trained model weights
    state_dict = torch.load(
        MODEL_PATH,
        map_location=device,
        weights_only=True
    )

    model.load_state_dict(state_dict)

    model.eval()

    print("Model loaded successfully.")

    # ======================================
    # Load Audio
    # ======================================

    waveform, sr = librosa.load(
        AUDIO_PATH,
        sr=16000,
        mono=True
    )

    duration = len(waveform) / sr

    print(f"Audio duration: {duration:.2f} seconds")

    # ======================================
    # Audio Preprocessing
    # ======================================

    inputs = processor(
        waveform,
        sampling_rate=16000,
        return_tensors="pt"
    )

    input_features = inputs.input_features.to(device)

    print("Input shape:", input_features.shape)

    # ======================================
    # Model Inference
    # ======================================

    with torch.inference_mode():

        logits = model(input_features)

        probabilities = torch.softmax(
            logits,
            dim=1
        )

    # ======================================
    # Predictions
    # ======================================

    top_probs, top_indices = torch.topk(
        probabilities[0],
        k=5
    )

    predicted_surah = top_indices[0].item() + 1

    print("\n===== Inference Results =====")

    print(f"Predicted Surah: {predicted_surah}")

    print("\nTop 5 Predictions:")

    for index, probability in zip(
        top_indices,
        top_probs
    ):

        surah_number = index.item() + 1
        confidence = probability.item() * 100

        print(
            f"Surah {surah_number:3d}: "
            f"{confidence:.2f}%"
        )


if __name__ == "__main__":
    main()
