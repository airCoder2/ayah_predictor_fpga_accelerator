
################################################################
# This is a generated script based on design: conv_accelerator_bd
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2020.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source conv_accelerator_bd_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# conv_accelerator_wrapper, bram_connect, bram_connect, bram_read_delay, bram_read_delay, bram_mux, bram_switch, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_connect, bram_read_delay, bram_read_delay, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch, bram_switch

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z020clg484-1
   set_property BOARD_PART em.avnet.com:zed:part0:1.4 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name conv_accelerator_bd

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################


# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_31 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_31() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_31 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_31() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_30 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_30() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_30 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_30() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_29 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_29() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_29 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_29() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_28 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_28() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_28 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_28() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_27 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_27() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_27 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_27() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_26 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_26() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_26 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_26() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_25 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_25() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_25 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_25() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_24 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_24() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_24 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_24() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_23 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_23() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_23 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_23() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_22 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_22() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_22 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_22() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_21 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_21() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_21 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_21() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_20 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_20() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_20 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_20() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_19 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_19() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_19 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_19() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_18 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_18() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_18 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_18() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_17 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_17() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_17 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_17() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_16 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_16() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_16 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_16() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_15 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_15() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_15 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_15() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_14 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_14() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_14 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_14() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_13 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_13() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_13 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_13() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_12 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_12() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_12 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_12() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_11 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_11() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_11 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_11() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_10 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_10() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_10 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_10() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_9 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_9() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_9 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_9() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_8 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_8() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_8 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_8() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_7 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_7() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_7 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_7() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_5 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_5() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_5 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_5() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_4 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_4() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_4 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_4() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_1
proc create_hier_cell_bram_filter_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram_filter_0
proc create_hier_cell_bram_filter_0 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram_filter_0() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT0


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {512} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_PORT0] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_15 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_15() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_31 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_31 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_15 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_15() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_30 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_30 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_14 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_14() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_29 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_29 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_14 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_14() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_28 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_28 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_13 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_13() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_27 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_27 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_13 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_13() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_26 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_26 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_12 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_12() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_25 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_25 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_12 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_12() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_24 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_24 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_11 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_11() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_23 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_23 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_11 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_11() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_22 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_22 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_10 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_10() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_21 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_21 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_10 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_10() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_20 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_20 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_9 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_9() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_19 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_19 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_9 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_9() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_18 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_18 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_8 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_8() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_17 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_17 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_8 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_8() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_16 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_16 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_7 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_7() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_15 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_15 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_7 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_7() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_14 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_14 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_13 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_13 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_12 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_12 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_5 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_5() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_11 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_11 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_5 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_5() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_10 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_10 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_4 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_4() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_9 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_9 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_4 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_4() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_8 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_8 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_7 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_7 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_6 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_6 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_5 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_5 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_4 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_4 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_3 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_3 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_2 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_2 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS1
proc create_hier_cell_TWO_FILTERS1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0_1 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1_1 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: TWO_FILTERS
proc create_hier_cell_TWO_FILTERS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_TWO_FILTERS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {11} \
 ] $bram_connect_0

  # Create instance: bram_filter_0
  create_hier_cell_bram_filter_0 $hier_obj bram_filter_0

  # Create instance: bram_filter_1
  create_hier_cell_bram_filter_1 $hier_obj bram_filter_1

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins bram_filter_0/BRAM_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins bram_filter_1/BRAM_PORT]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins bram_connect_0/M_BRAM0] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins bram_connect_0/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins bram_filter_0/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins bram_filter_1/BRAM_PORT0] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins bram_filter_0/invert_banks] [get_bd_pins bram_filter_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_7 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_7() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_15 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_15 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_7 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_7() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_14 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_14 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_13 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_13 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_6 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_6() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_12 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_12 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_5 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_5() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_11 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_11 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_5 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_5() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_10 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_10 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_4 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_4() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_9 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_9 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_4 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_4() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_8 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_8 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_7 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_7 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_6 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_6 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_5 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_5 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_4 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_4 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_3 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_3 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_2 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_2 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS1
proc create_hier_cell_FOUR_FILTERS1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS_1 $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1_1 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: FOUR_FILTERS
proc create_hier_cell_FOUR_FILTERS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_FOUR_FILTERS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: TWO_FILTERS
  create_hier_cell_TWO_FILTERS $hier_obj TWO_FILTERS

  # Create instance: TWO_FILTERS1
  create_hier_cell_TWO_FILTERS1 $hier_obj TWO_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {12} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins TWO_FILTERS/invert_banks] [get_bd_pins TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS1
proc create_hier_cell_EIGHT_FILTERS1_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS1_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_7 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_7 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS
proc create_hier_cell_EIGHT_FILTERS_3 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS_3() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_6 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_6 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS1
proc create_hier_cell_EIGHT_FILTERS1_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS1_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_5 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_5 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS
proc create_hier_cell_EIGHT_FILTERS_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_4 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_4 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS1
proc create_hier_cell_EIGHT_FILTERS1_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS1_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_3 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_3 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS
proc create_hier_cell_EIGHT_FILTERS_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_2 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_2 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS1
proc create_hier_cell_EIGHT_FILTERS1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS_1 $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1_1 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: EIGHT_FILTERS
proc create_hier_cell_EIGHT_FILTERS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_EIGHT_FILTERS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: FOUR_FILTERS
  create_hier_cell_FOUR_FILTERS $hier_obj FOUR_FILTERS

  # Create instance: FOUR_FILTERS1
  create_hier_cell_FOUR_FILTERS1 $hier_obj FOUR_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {13} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins FOUR_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins FOUR_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins FOUR_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins FOUR_FILTERS/invert_banks] [get_bd_pins FOUR_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: SIXTEEN_FILTERS1
proc create_hier_cell_SIXTEEN_FILTERS1_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_SIXTEEN_FILTERS1_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: EIGHT_FILTERS
  create_hier_cell_EIGHT_FILTERS_3 $hier_obj EIGHT_FILTERS

  # Create instance: EIGHT_FILTERS1
  create_hier_cell_EIGHT_FILTERS1_3 $hier_obj EIGHT_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {14} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins EIGHT_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins EIGHT_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins EIGHT_FILTERS/invert_banks] [get_bd_pins EIGHT_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: SIXTEEN_FILTERS
proc create_hier_cell_SIXTEEN_FILTERS_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_SIXTEEN_FILTERS_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: EIGHT_FILTERS
  create_hier_cell_EIGHT_FILTERS_2 $hier_obj EIGHT_FILTERS

  # Create instance: EIGHT_FILTERS1
  create_hier_cell_EIGHT_FILTERS1_2 $hier_obj EIGHT_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {14} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins EIGHT_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins EIGHT_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins EIGHT_FILTERS/invert_banks] [get_bd_pins EIGHT_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: SIXTEEN_FILTERS1
proc create_hier_cell_SIXTEEN_FILTERS1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_SIXTEEN_FILTERS1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: EIGHT_FILTERS
  create_hier_cell_EIGHT_FILTERS_1 $hier_obj EIGHT_FILTERS

  # Create instance: EIGHT_FILTERS1
  create_hier_cell_EIGHT_FILTERS1_1 $hier_obj EIGHT_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {14} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins EIGHT_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins EIGHT_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins EIGHT_FILTERS/invert_banks] [get_bd_pins EIGHT_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: SIXTEEN_FILTERS
proc create_hier_cell_SIXTEEN_FILTERS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_SIXTEEN_FILTERS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: EIGHT_FILTERS
  create_hier_cell_EIGHT_FILTERS $hier_obj EIGHT_FILTERS

  # Create instance: EIGHT_FILTERS1
  create_hier_cell_EIGHT_FILTERS1 $hier_obj EIGHT_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {14} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins EIGHT_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins EIGHT_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM0 [get_bd_intf_pins EIGHT_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM1 [get_bd_intf_pins EIGHT_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins EIGHT_FILTERS/invert_banks] [get_bd_pins EIGHT_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: THIRTY_TWO_FILTERS1
proc create_hier_cell_THIRTY_TWO_FILTERS1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_THIRTY_TWO_FILTERS1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_16

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_17

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_18

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_19

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_20

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_21

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_22

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_23

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_24

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_25

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_26

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_27

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_28

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_29

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_30

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_31

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: SIXTEEN_FILTERS
  create_hier_cell_SIXTEEN_FILTERS_1 $hier_obj SIXTEEN_FILTERS

  # Create instance: SIXTEEN_FILTERS1
  create_hier_cell_SIXTEEN_FILTERS1_1 $hier_obj SIXTEEN_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {15} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_16_1 [get_bd_intf_pins BRAM_PORT_FILTER_16] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_17_1 [get_bd_intf_pins BRAM_PORT_FILTER_17] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_18_1 [get_bd_intf_pins BRAM_PORT_FILTER_18] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_19_1 [get_bd_intf_pins BRAM_PORT_FILTER_19] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_20_1 [get_bd_intf_pins BRAM_PORT_FILTER_20] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_21_1 [get_bd_intf_pins BRAM_PORT_FILTER_21] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_22_1 [get_bd_intf_pins BRAM_PORT_FILTER_22] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_23_1 [get_bd_intf_pins BRAM_PORT_FILTER_23] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_24_1 [get_bd_intf_pins BRAM_PORT_FILTER_24] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_25_1 [get_bd_intf_pins BRAM_PORT_FILTER_25] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_26_1 [get_bd_intf_pins BRAM_PORT_FILTER_26] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_27_1 [get_bd_intf_pins BRAM_PORT_FILTER_27] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_28_1 [get_bd_intf_pins BRAM_PORT_FILTER_28] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_29_1 [get_bd_intf_pins BRAM_PORT_FILTER_29] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_30_1 [get_bd_intf_pins BRAM_PORT_FILTER_30] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_31_1 [get_bd_intf_pins BRAM_PORT_FILTER_31] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins SIXTEEN_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins SIXTEEN_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins SIXTEEN_FILTERS/invert_banks] [get_bd_pins SIXTEEN_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: THIRTY_TWO_FILTERS
proc create_hier_cell_THIRTY_TWO_FILTERS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_THIRTY_TWO_FILTERS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_16

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_17

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_18

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_19

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_20

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_21

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_22

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_23

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_24

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_25

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_26

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_27

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_28

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_29

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_30

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_31

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 S_BRAM


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: SIXTEEN_FILTERS
  create_hier_cell_SIXTEEN_FILTERS $hier_obj SIXTEEN_FILTERS

  # Create instance: SIXTEEN_FILTERS1
  create_hier_cell_SIXTEEN_FILTERS1 $hier_obj SIXTEEN_FILTERS1

  # Create instance: bram_connect_0, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_0
  if { [catch {set bram_connect_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {15} \
 ] $bram_connect_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_1 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_16_1 [get_bd_intf_pins BRAM_PORT_FILTER_16] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_17_1 [get_bd_intf_pins BRAM_PORT_FILTER_17] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_18_1 [get_bd_intf_pins BRAM_PORT_FILTER_18] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_19_1 [get_bd_intf_pins BRAM_PORT_FILTER_19] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_1 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_20_1 [get_bd_intf_pins BRAM_PORT_FILTER_20] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_21_1 [get_bd_intf_pins BRAM_PORT_FILTER_21] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_22_1 [get_bd_intf_pins BRAM_PORT_FILTER_22] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_23_1 [get_bd_intf_pins BRAM_PORT_FILTER_23] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_24_1 [get_bd_intf_pins BRAM_PORT_FILTER_24] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_25_1 [get_bd_intf_pins BRAM_PORT_FILTER_25] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_26_1 [get_bd_intf_pins BRAM_PORT_FILTER_26] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_27_1 [get_bd_intf_pins BRAM_PORT_FILTER_27] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_28_1 [get_bd_intf_pins BRAM_PORT_FILTER_28] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_29_1 [get_bd_intf_pins BRAM_PORT_FILTER_29] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_1 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_30_1 [get_bd_intf_pins BRAM_PORT_FILTER_30] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_31_1 [get_bd_intf_pins BRAM_PORT_FILTER_31] [get_bd_intf_pins SIXTEEN_FILTERS1/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_1 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins SIXTEEN_FILTERS/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins SIXTEEN_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM0]
  connect_bd_intf_net -intf_net S_BRAM_2 [get_bd_intf_pins SIXTEEN_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_0/M_BRAM1]
  connect_bd_intf_net -intf_net S_BRAM_3 [get_bd_intf_pins S_BRAM] [get_bd_intf_pins bram_connect_0/S_BRAM]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins SIXTEEN_FILTERS/invert_banks] [get_bd_pins SIXTEEN_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: SIXTY_FOUR_FILTERS
proc create_hier_cell_SIXTY_FOUR_FILTERS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_SIXTY_FOUR_FILTERS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER_DMA_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_0

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_2

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_3

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_4

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_5

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_6

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_7

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_8

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_9

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_16

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_17

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_18

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_19

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_20

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_21

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_22

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_23

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_24

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_25

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_26

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_27

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_28

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_29

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_30

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_31

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_32

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_33

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_34

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_35

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_36

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_37

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_38

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_39

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_40

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_41

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_42

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_43

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_44

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_45

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_46

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_47

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_48

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_49

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_50

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_51

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_52

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_53

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_54

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_55

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_56

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_57

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_58

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_59

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_60

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_61

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_62

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_63


  # Create pins
  create_bd_pin -dir I invert_banks

  # Create instance: THIRTY_TWO_FILTERS
  create_hier_cell_THIRTY_TWO_FILTERS $hier_obj THIRTY_TWO_FILTERS

  # Create instance: THIRTY_TWO_FILTERS1
  create_hier_cell_THIRTY_TWO_FILTERS1 $hier_obj THIRTY_TWO_FILTERS1

  # Create instance: bram_connect_5, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_5
  if { [catch {set bram_connect_5 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_5 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {16} \
 ] $bram_connect_5

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_2 [get_bd_intf_pins BRAM_PORT_FILTER_0] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_16_1 [get_bd_intf_pins BRAM_PORT_FILTER_16] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_16]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_17_1 [get_bd_intf_pins BRAM_PORT_FILTER_17] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_17]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_18_1 [get_bd_intf_pins BRAM_PORT_FILTER_18] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_18]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_19_1 [get_bd_intf_pins BRAM_PORT_FILTER_19] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_19]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_2 [get_bd_intf_pins BRAM_PORT_FILTER_1] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_20_1 [get_bd_intf_pins BRAM_PORT_FILTER_20] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_20]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_21_1 [get_bd_intf_pins BRAM_PORT_FILTER_21] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_21]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_22_1 [get_bd_intf_pins BRAM_PORT_FILTER_22] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_22]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_23_1 [get_bd_intf_pins BRAM_PORT_FILTER_23] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_23]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_24_1 [get_bd_intf_pins BRAM_PORT_FILTER_24] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_24]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_25_1 [get_bd_intf_pins BRAM_PORT_FILTER_25] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_25]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_26_1 [get_bd_intf_pins BRAM_PORT_FILTER_26] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_26]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_27_1 [get_bd_intf_pins BRAM_PORT_FILTER_27] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_27]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_28_1 [get_bd_intf_pins BRAM_PORT_FILTER_28] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_28]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_29_1 [get_bd_intf_pins BRAM_PORT_FILTER_29] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_29]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_2 [get_bd_intf_pins BRAM_PORT_FILTER_2] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_30_1 [get_bd_intf_pins BRAM_PORT_FILTER_30] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_30]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_31_1 [get_bd_intf_pins BRAM_PORT_FILTER_31] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_31]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_32_1 [get_bd_intf_pins BRAM_PORT_FILTER_32] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_33_1 [get_bd_intf_pins BRAM_PORT_FILTER_33] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_34_1 [get_bd_intf_pins BRAM_PORT_FILTER_34] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_35_1 [get_bd_intf_pins BRAM_PORT_FILTER_35] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_36_1 [get_bd_intf_pins BRAM_PORT_FILTER_36] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_37_1 [get_bd_intf_pins BRAM_PORT_FILTER_37] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_38_1 [get_bd_intf_pins BRAM_PORT_FILTER_38] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_39_1 [get_bd_intf_pins BRAM_PORT_FILTER_39] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_2 [get_bd_intf_pins BRAM_PORT_FILTER_3] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_40_1 [get_bd_intf_pins BRAM_PORT_FILTER_40] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_41_1 [get_bd_intf_pins BRAM_PORT_FILTER_41] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_42_1 [get_bd_intf_pins BRAM_PORT_FILTER_42] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_43_1 [get_bd_intf_pins BRAM_PORT_FILTER_43] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_44_1 [get_bd_intf_pins BRAM_PORT_FILTER_44] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_45_1 [get_bd_intf_pins BRAM_PORT_FILTER_45] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_46_1 [get_bd_intf_pins BRAM_PORT_FILTER_46] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_47_1 [get_bd_intf_pins BRAM_PORT_FILTER_47] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_48_1 [get_bd_intf_pins BRAM_PORT_FILTER_48] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_16]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_49_1 [get_bd_intf_pins BRAM_PORT_FILTER_49] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_17]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_4] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_50_1 [get_bd_intf_pins BRAM_PORT_FILTER_50] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_18]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_51_1 [get_bd_intf_pins BRAM_PORT_FILTER_51] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_19]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_52_1 [get_bd_intf_pins BRAM_PORT_FILTER_52] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_20]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_53_1 [get_bd_intf_pins BRAM_PORT_FILTER_53] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_21]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_54_1 [get_bd_intf_pins BRAM_PORT_FILTER_54] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_22]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_55_1 [get_bd_intf_pins BRAM_PORT_FILTER_55] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_23]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_56_1 [get_bd_intf_pins BRAM_PORT_FILTER_56] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_24]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_57_1 [get_bd_intf_pins BRAM_PORT_FILTER_57] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_25]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_58_1 [get_bd_intf_pins BRAM_PORT_FILTER_58] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_26]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_59_1 [get_bd_intf_pins BRAM_PORT_FILTER_59] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_27]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_5] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_60_1 [get_bd_intf_pins BRAM_PORT_FILTER_60] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_28]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_61_1 [get_bd_intf_pins BRAM_PORT_FILTER_61] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_29]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_62_1 [get_bd_intf_pins BRAM_PORT_FILTER_62] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_30]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_63_1 [get_bd_intf_pins BRAM_PORT_FILTER_63] [get_bd_intf_pins THIRTY_TWO_FILTERS1/BRAM_PORT_FILTER_31]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_6] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_7] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_8] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_9] [get_bd_intf_pins THIRTY_TWO_FILTERS/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net S_BRAM_1 [get_bd_intf_pins BRAM_FILTER_DMA_PORT] [get_bd_intf_pins bram_connect_5/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM2 [get_bd_intf_pins THIRTY_TWO_FILTERS/S_BRAM] [get_bd_intf_pins bram_connect_5/M_BRAM0]
  connect_bd_intf_net -intf_net bram_connect_0_M_BRAM3 [get_bd_intf_pins THIRTY_TWO_FILTERS1/S_BRAM] [get_bd_intf_pins bram_connect_5/M_BRAM1]

  # Create port connections
  connect_bd_net -net invert_banks_1 [get_bd_pins invert_banks] [get_bd_pins THIRTY_TWO_FILTERS/invert_banks] [get_bd_pins THIRTY_TWO_FILTERS1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: BRAM_OUTPUT_BANKS
proc create_hier_cell_BRAM_OUTPUT_BANKS { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_BRAM_OUTPUT_BANKS() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT_ACCEL_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT_DMA_PORT


  # Create pins
  create_bd_pin -dir I invert_output_banks

  # Create instance: blk_mem_gen_0, and set properties
  set blk_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.Algorithm {Minimum_Area} \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Primitive {8kx2} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {12288} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_0

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {12288} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_switch_1, and set properties
  set block_name bram_switch
  set block_cell_name bram_switch_1
  if { [catch {set bram_switch_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_switch_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_switch_1

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT_1 [get_bd_intf_pins BRAM_OUTPUT_ACCEL_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT1]
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins BRAM_OUTPUT_DMA_PORT] [get_bd_intf_pins bram_switch_1/BRAM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA0 [get_bd_intf_pins blk_mem_gen_0/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT0]
  connect_bd_intf_net -intf_net bram_switch_0_BLK_MEM_PORTA1 [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_switch_1/BLK_MEM_PORT1]

  # Create port connections
  connect_bd_net -net invert_banks_0_2 [get_bd_pins invert_output_banks] [get_bd_pins bram_switch_1/invert_banks]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: BRAM_INPUT_BANK
proc create_hier_cell_BRAM_INPUT_BANK { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_BRAM_INPUT_BANK() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT_ACCEL_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT_DMA_PORT


  # Create pins
  create_bd_pin -dir I accelerator_controls_input_bram

  # Create instance: blk_mem_gen_1, and set properties
  set blk_mem_gen_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 blk_mem_gen_1 ]
  set_property -dict [ list \
   CONFIG.Byte_Size {8} \
   CONFIG.EN_SAFETY_CKT {false} \
   CONFIG.Enable_32bit_Address {true} \
   CONFIG.Enable_A {Use_ENA_Pin} \
   CONFIG.Enable_B {Always_Enabled} \
   CONFIG.Memory_Type {Single_Port_RAM} \
   CONFIG.Operating_Mode_A {WRITE_FIRST} \
   CONFIG.Operating_Mode_B {WRITE_FIRST} \
   CONFIG.Port_B_Clock {0} \
   CONFIG.Port_B_Enable_Rate {0} \
   CONFIG.Port_B_Write_Rate {0} \
   CONFIG.Read_Width_A {32} \
   CONFIG.Read_Width_B {32} \
   CONFIG.Register_PortA_Output_of_Memory_Core {false} \
   CONFIG.Register_PortA_Output_of_Memory_Primitives {false} \
   CONFIG.Register_PortB_Output_of_Memory_Primitives {false} \
   CONFIG.Use_Byte_Write_Enable {true} \
   CONFIG.Use_REGCEA_Pin {false} \
   CONFIG.Use_RSTA_Pin {true} \
   CONFIG.Use_RSTB_Pin {false} \
   CONFIG.Write_Depth_A {36864} \
   CONFIG.Write_Width_A {32} \
   CONFIG.Write_Width_B {32} \
   CONFIG.use_bram_block {Stand_Alone} \
 ] $blk_mem_gen_1

  # Create instance: bram_mux_0, and set properties
  set block_name bram_mux
  set block_cell_name bram_mux_0
  if { [catch {set bram_mux_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_mux_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.ADDR_DEPTH {32} \
   CONFIG.DATA_WIDTH {32} \
 ] $bram_mux_0

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_PORT0_1 [get_bd_intf_pins BRAM_INPUT_DMA_PORT] [get_bd_intf_pins bram_mux_0/BRAM_PORT0]
  connect_bd_intf_net -intf_net BRAM_PORT1_1 [get_bd_intf_pins BRAM_INPUT_ACCEL_PORT] [get_bd_intf_pins bram_mux_0/BRAM_PORT1]
  connect_bd_intf_net -intf_net bram_mux_0_BRAM_PORT [get_bd_intf_pins blk_mem_gen_1/BRAM_PORTA] [get_bd_intf_pins bram_mux_0/BRAM_PORT]

  # Create port connections
  connect_bd_net -net sel_1 [get_bd_pins accelerator_controls_input_bram] [get_bd_pins bram_mux_0/sel]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: bram
proc create_hier_cell_bram { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_bram() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT_ACCEL_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT_ACCEL_PORT

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_00

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_01

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_02

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_03

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_04

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_05

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_06

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_07

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_08

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_09

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_11

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_13

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_14

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_15

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_16

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_17

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_18

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_19

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_20

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_21

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_22

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_23

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_24

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_25

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_26

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_27

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_28

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_29

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_30

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_31

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_32

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_33

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_34

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_35

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_36

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_37

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_38

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_39

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_40

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_41

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_42

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_43

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_44

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_45

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_46

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_47

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_48

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_49

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_50

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_51

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_52

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_53

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_54

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_55

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_56

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_57

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_58

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_59

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_60

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_61

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_62

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:bram_rtl:1.0 BRAM_PORT_FILTER_63

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI_BRAM


  # Create pins
  create_bd_pin -dir I accelerator_controls_input_bram
  create_bd_pin -dir I aclk_0
  create_bd_pin -dir I aresetn_0
  create_bd_pin -dir I invert_filter_banks
  create_bd_pin -dir I invert_output_banks

  # Create instance: BRAM_INPUT_BANK
  create_hier_cell_BRAM_INPUT_BANK $hier_obj BRAM_INPUT_BANK

  # Create instance: BRAM_OUTPUT_BANKS
  create_hier_cell_BRAM_OUTPUT_BANKS $hier_obj BRAM_OUTPUT_BANKS

  # Create instance: SIXTY_FOUR_FILTERS
  create_hier_cell_SIXTY_FOUR_FILTERS $hier_obj SIXTY_FOUR_FILTERS

  # Create instance: axi_bram_ctrl_0, and set properties
  set axi_bram_ctrl_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 axi_bram_ctrl_0 ]
  set_property -dict [ list \
   CONFIG.READ_LATENCY {2} \
   CONFIG.SINGLE_PORT_BRAM {1} \
 ] $axi_bram_ctrl_0

  # Create instance: bram_connect_5, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_5
  if { [catch {set bram_connect_5 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_5 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {18} \
 ] $bram_connect_5

  # Create instance: bram_connect_6, and set properties
  set block_name bram_connect
  set block_cell_name bram_connect_6
  if { [catch {set bram_connect_6 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_connect_6 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property USER_COMMENTS.comment_3 "BIT_19: OUTPUT/INPUT(1) OR FILTERS(0)
BIT_18:  OUTPUT(1) OR INPUT(0)" [get_bd_cells /bram/bram_connect_6]
  set_property USER_COMMENTS.comment_4 "Enter Comments here" [get_bd_cells /bram/bram_connect_6]
  set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.M_ADDR_WIDTH {17} \
 ] $bram_connect_6

  # Create instance: bram_read_delay_0, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_0
  if { [catch {set bram_read_delay_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bram_read_delay_1, and set properties
  set block_name bram_read_delay
  set block_cell_name bram_read_delay_1
  if { [catch {set bram_read_delay_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bram_read_delay_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_INPUT_ACCEL_PORT_1 [get_bd_intf_pins BRAM_INPUT_ACCEL_PORT] [get_bd_intf_pins BRAM_INPUT_BANK/BRAM_INPUT_ACCEL_PORT]
  connect_bd_intf_net -intf_net BRAM_OUTPUT_ACCEL_PORT_1 [get_bd_intf_pins BRAM_OUTPUT_ACCEL_PORT] [get_bd_intf_pins BRAM_OUTPUT_BANKS/BRAM_OUTPUT_ACCEL_PORT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_0_2 [get_bd_intf_pins BRAM_PORT_FILTER_00] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_0]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins BRAM_PORT_FILTER_10] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_11_1 [get_bd_intf_pins BRAM_PORT_FILTER_11] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_11]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_12_1 [get_bd_intf_pins BRAM_PORT_FILTER_12] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_12]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins BRAM_PORT_FILTER_13] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_14_1 [get_bd_intf_pins BRAM_PORT_FILTER_14] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_14]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_15_1 [get_bd_intf_pins BRAM_PORT_FILTER_15] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_15]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_16_1 [get_bd_intf_pins BRAM_PORT_FILTER_16] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_16]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_17_1 [get_bd_intf_pins BRAM_PORT_FILTER_17] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_17]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_18_1 [get_bd_intf_pins BRAM_PORT_FILTER_18] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_18]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_19_1 [get_bd_intf_pins BRAM_PORT_FILTER_19] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_19]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_1_2 [get_bd_intf_pins BRAM_PORT_FILTER_01] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_1]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_20_1 [get_bd_intf_pins BRAM_PORT_FILTER_20] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_20]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_21_1 [get_bd_intf_pins BRAM_PORT_FILTER_21] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_21]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_22_1 [get_bd_intf_pins BRAM_PORT_FILTER_22] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_22]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_23_1 [get_bd_intf_pins BRAM_PORT_FILTER_23] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_23]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_24_1 [get_bd_intf_pins BRAM_PORT_FILTER_24] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_24]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_25_1 [get_bd_intf_pins BRAM_PORT_FILTER_25] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_25]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_26_1 [get_bd_intf_pins BRAM_PORT_FILTER_26] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_26]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_27_1 [get_bd_intf_pins BRAM_PORT_FILTER_27] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_27]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_28_1 [get_bd_intf_pins BRAM_PORT_FILTER_28] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_28]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_29_1 [get_bd_intf_pins BRAM_PORT_FILTER_29] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_29]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_2_2 [get_bd_intf_pins BRAM_PORT_FILTER_02] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_2]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_30_1 [get_bd_intf_pins BRAM_PORT_FILTER_30] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_30]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_31_1 [get_bd_intf_pins BRAM_PORT_FILTER_31] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_31]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_32_1 [get_bd_intf_pins BRAM_PORT_FILTER_32] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_32]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_33_1 [get_bd_intf_pins BRAM_PORT_FILTER_33] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_33]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_34_1 [get_bd_intf_pins BRAM_PORT_FILTER_34] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_34]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_35_1 [get_bd_intf_pins BRAM_PORT_FILTER_35] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_35]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_36_1 [get_bd_intf_pins BRAM_PORT_FILTER_36] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_36]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_37_1 [get_bd_intf_pins BRAM_PORT_FILTER_37] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_37]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_38_1 [get_bd_intf_pins BRAM_PORT_FILTER_38] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_38]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_39_1 [get_bd_intf_pins BRAM_PORT_FILTER_39] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_39]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_3_2 [get_bd_intf_pins BRAM_PORT_FILTER_03] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_3]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_40_1 [get_bd_intf_pins BRAM_PORT_FILTER_40] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_40]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_41_1 [get_bd_intf_pins BRAM_PORT_FILTER_41] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_41]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_42_1 [get_bd_intf_pins BRAM_PORT_FILTER_42] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_42]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_43_1 [get_bd_intf_pins BRAM_PORT_FILTER_43] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_43]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_44_1 [get_bd_intf_pins BRAM_PORT_FILTER_44] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_44]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_45_1 [get_bd_intf_pins BRAM_PORT_FILTER_45] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_45]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_46_1 [get_bd_intf_pins BRAM_PORT_FILTER_46] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_46]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_47_1 [get_bd_intf_pins BRAM_PORT_FILTER_47] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_47]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_48_1 [get_bd_intf_pins BRAM_PORT_FILTER_48] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_48]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_49_1 [get_bd_intf_pins BRAM_PORT_FILTER_49] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_49]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_4_1 [get_bd_intf_pins BRAM_PORT_FILTER_04] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_4]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_50_1 [get_bd_intf_pins BRAM_PORT_FILTER_50] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_50]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_51_1 [get_bd_intf_pins BRAM_PORT_FILTER_51] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_51]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_52_1 [get_bd_intf_pins BRAM_PORT_FILTER_52] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_52]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_53_1 [get_bd_intf_pins BRAM_PORT_FILTER_53] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_53]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_54_1 [get_bd_intf_pins BRAM_PORT_FILTER_54] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_54]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_55_1 [get_bd_intf_pins BRAM_PORT_FILTER_55] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_55]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_56_1 [get_bd_intf_pins BRAM_PORT_FILTER_56] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_56]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_57_1 [get_bd_intf_pins BRAM_PORT_FILTER_57] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_57]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_58_1 [get_bd_intf_pins BRAM_PORT_FILTER_58] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_58]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_59_1 [get_bd_intf_pins BRAM_PORT_FILTER_59] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_59]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_5_1 [get_bd_intf_pins BRAM_PORT_FILTER_05] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_5]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_60_1 [get_bd_intf_pins BRAM_PORT_FILTER_60] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_60]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_61_1 [get_bd_intf_pins BRAM_PORT_FILTER_61] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_61]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_62_1 [get_bd_intf_pins BRAM_PORT_FILTER_62] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_62]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_63_1 [get_bd_intf_pins BRAM_PORT_FILTER_63] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_63]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_6_1 [get_bd_intf_pins BRAM_PORT_FILTER_06] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_6]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_7_1 [get_bd_intf_pins BRAM_PORT_FILTER_07] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_7]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_8_1 [get_bd_intf_pins BRAM_PORT_FILTER_08] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_8]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_9_1 [get_bd_intf_pins BRAM_PORT_FILTER_09] [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_PORT_FILTER_9]
  connect_bd_intf_net -intf_net S_AXI_BRAM_1 [get_bd_intf_pins S_AXI_BRAM] [get_bd_intf_pins axi_bram_ctrl_0/S_AXI]
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins axi_bram_ctrl_0/BRAM_PORTA] [get_bd_intf_pins bram_connect_5/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_5_M_BRAM0 [get_bd_intf_pins bram_connect_5/M_BRAM0] [get_bd_intf_pins bram_connect_6/S_BRAM]
  connect_bd_intf_net -intf_net bram_connect_5_M_BRAM1 [get_bd_intf_pins bram_connect_5/M_BRAM1] [get_bd_intf_pins bram_read_delay_0/M_BRAM]
  connect_bd_intf_net -intf_net bram_connect_6_M_BRAM0 [get_bd_intf_pins SIXTY_FOUR_FILTERS/BRAM_FILTER_DMA_PORT] [get_bd_intf_pins bram_connect_6/M_BRAM0]
  connect_bd_intf_net -intf_net bram_connect_6_M_BRAM1 [get_bd_intf_pins bram_connect_6/M_BRAM1] [get_bd_intf_pins bram_read_delay_1/M_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_0_S_BRAM [get_bd_intf_pins BRAM_INPUT_BANK/BRAM_INPUT_DMA_PORT] [get_bd_intf_pins bram_read_delay_0/S_BRAM]
  connect_bd_intf_net -intf_net bram_read_delay_1_S_BRAM [get_bd_intf_pins BRAM_OUTPUT_BANKS/BRAM_OUTPUT_DMA_PORT] [get_bd_intf_pins bram_read_delay_1/S_BRAM]

  # Create port connections
  connect_bd_net -net accelerator_controls_input_bram_1 [get_bd_pins accelerator_controls_input_bram] [get_bd_pins BRAM_INPUT_BANK/accelerator_controls_input_bram]
  connect_bd_net -net aresetn_0_1 [get_bd_pins aresetn_0] [get_bd_pins axi_bram_ctrl_0/s_axi_aresetn]
  connect_bd_net -net invert_filter_banks_1 [get_bd_pins invert_filter_banks] [get_bd_pins SIXTY_FOUR_FILTERS/invert_banks]
  connect_bd_net -net invert_output_banks_1 [get_bd_pins invert_output_banks] [get_bd_pins BRAM_OUTPUT_BANKS/invert_output_banks]
  connect_bd_net -net s_axi_aclk_1 [get_bd_pins aclk_0] [get_bd_pins axi_bram_ctrl_0/s_axi_aclk]

  # Restore current instance
  current_bd_instance $oldCurInst
}


# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set DDR [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:ddrx_rtl:1.0 DDR ]

  set FIXED_IO [ create_bd_intf_port -mode Master -vlnv xilinx.com:display_processing_system7:fixedio_rtl:1.0 FIXED_IO ]


  # Create ports

  # Create instance: axi_cdma_0, and set properties
  set axi_cdma_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_cdma:4.1 axi_cdma_0 ]
  set_property -dict [ list \
   CONFIG.C_INCLUDE_DRE {1} \
   CONFIG.C_INCLUDE_SG {0} \
   CONFIG.C_M_AXI_MAX_BURST_LEN {256} \
 ] $axi_cdma_0

  # Create instance: axi_crossbar_0, and set properties
  set axi_crossbar_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_crossbar:2.1 axi_crossbar_0 ]
  set_property -dict [ list \
   CONFIG.CONNECTIVITY_MODE {SASD} \
   CONFIG.NUM_MI {2} \
   CONFIG.STRATEGY {1} \
 ] $axi_crossbar_0

  # Create instance: axi_crossbar_1, and set properties
  set axi_crossbar_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_crossbar:2.1 axi_crossbar_1 ]

  # Create instance: axi_protocol_convert_0, and set properties
  set axi_protocol_convert_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_protocol_converter:2.1 axi_protocol_convert_0 ]
  set_property -dict [ list \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.MI_PROTOCOL {AXI4LITE} \
   CONFIG.TRANSLATION_MODE {2} \
 ] $axi_protocol_convert_0

  # Create instance: axi_protocol_convert_3, and set properties
  set axi_protocol_convert_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_protocol_converter:2.1 axi_protocol_convert_3 ]

  # Create instance: bram
  create_hier_cell_bram [current_bd_instance .] bram

  # Create instance: conv_accelerator_wra_0, and set properties
  set block_name conv_accelerator_wrapper
  set block_cell_name conv_accelerator_wra_0
  if { [catch {set conv_accelerator_wra_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $conv_accelerator_wra_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: processing_system7_0, and set properties
  set processing_system7_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 processing_system7_0 ]
  set_property -dict [ list \
   CONFIG.PCW_ACT_APU_PERIPHERAL_FREQMHZ {666.666687} \
   CONFIG.PCW_ACT_CAN0_PERIPHERAL_FREQMHZ {23.8095} \
   CONFIG.PCW_ACT_CAN1_PERIPHERAL_FREQMHZ {23.8095} \
   CONFIG.PCW_ACT_CAN_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_DCI_PERIPHERAL_FREQMHZ {10.158730} \
   CONFIG.PCW_ACT_ENET0_PERIPHERAL_FREQMHZ {125.000000} \
   CONFIG.PCW_ACT_ENET1_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_FPGA0_PERIPHERAL_FREQMHZ {50.000000} \
   CONFIG.PCW_ACT_FPGA1_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_FPGA2_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_FPGA3_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_I2C_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_ACT_PCAP_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_QSPI_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_SDIO_PERIPHERAL_FREQMHZ {50.000000} \
   CONFIG.PCW_ACT_SMC_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_SPI_PERIPHERAL_FREQMHZ {10.000000} \
   CONFIG.PCW_ACT_TPIU_PERIPHERAL_FREQMHZ {200.000000} \
   CONFIG.PCW_ACT_TTC0_CLK0_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC0_CLK1_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC0_CLK2_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC1_CLK0_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC1_CLK1_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC1_CLK2_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_ACT_TTC_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_ACT_UART_PERIPHERAL_FREQMHZ {50.000000} \
   CONFIG.PCW_ACT_USB0_PERIPHERAL_FREQMHZ {60} \
   CONFIG.PCW_ACT_USB1_PERIPHERAL_FREQMHZ {60} \
   CONFIG.PCW_ACT_WDT_PERIPHERAL_FREQMHZ {111.111115} \
   CONFIG.PCW_APU_CLK_RATIO_ENABLE {6:2:1} \
   CONFIG.PCW_APU_PERIPHERAL_FREQMHZ {666.666667} \
   CONFIG.PCW_ARMPLL_CTRL_FBDIV {40} \
   CONFIG.PCW_CAN0_BASEADDR {0xE0008000} \
   CONFIG.PCW_CAN0_GRP_CLK_ENABLE {0} \
   CONFIG.PCW_CAN0_HIGHADDR {0xE0008FFF} \
   CONFIG.PCW_CAN0_PERIPHERAL_CLKSRC {External} \
   CONFIG.PCW_CAN0_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_CAN0_PERIPHERAL_FREQMHZ {-1} \
   CONFIG.PCW_CAN1_BASEADDR {0xE0009000} \
   CONFIG.PCW_CAN1_GRP_CLK_ENABLE {0} \
   CONFIG.PCW_CAN1_HIGHADDR {0xE0009FFF} \
   CONFIG.PCW_CAN1_PERIPHERAL_CLKSRC {External} \
   CONFIG.PCW_CAN1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_CAN1_PERIPHERAL_FREQMHZ {-1} \
   CONFIG.PCW_CAN_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_CAN_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_CAN_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_CAN_PERIPHERAL_FREQMHZ {100} \
   CONFIG.PCW_CAN_PERIPHERAL_VALID {0} \
   CONFIG.PCW_CLK0_FREQ {50000000} \
   CONFIG.PCW_CLK1_FREQ {10000000} \
   CONFIG.PCW_CLK2_FREQ {10000000} \
   CONFIG.PCW_CLK3_FREQ {10000000} \
   CONFIG.PCW_CORE0_FIQ_INTR {0} \
   CONFIG.PCW_CORE0_IRQ_INTR {0} \
   CONFIG.PCW_CORE1_FIQ_INTR {0} \
   CONFIG.PCW_CORE1_IRQ_INTR {0} \
   CONFIG.PCW_CPU_CPU_6X4X_MAX_RANGE {667} \
   CONFIG.PCW_CPU_CPU_PLL_FREQMHZ {1333.333} \
   CONFIG.PCW_CPU_PERIPHERAL_CLKSRC {ARM PLL} \
   CONFIG.PCW_CPU_PERIPHERAL_DIVISOR0 {2} \
   CONFIG.PCW_CRYSTAL_PERIPHERAL_FREQMHZ {33.333333} \
   CONFIG.PCW_DCI_PERIPHERAL_CLKSRC {DDR PLL} \
   CONFIG.PCW_DCI_PERIPHERAL_DIVISOR0 {15} \
   CONFIG.PCW_DCI_PERIPHERAL_DIVISOR1 {7} \
   CONFIG.PCW_DCI_PERIPHERAL_FREQMHZ {10.159} \
   CONFIG.PCW_DDRPLL_CTRL_FBDIV {32} \
   CONFIG.PCW_DDR_DDR_PLL_FREQMHZ {1066.667} \
   CONFIG.PCW_DDR_HPRLPR_QUEUE_PARTITION {HPR(0)/LPR(32)} \
   CONFIG.PCW_DDR_HPR_TO_CRITICAL_PRIORITY_LEVEL {15} \
   CONFIG.PCW_DDR_LPR_TO_CRITICAL_PRIORITY_LEVEL {2} \
   CONFIG.PCW_DDR_PERIPHERAL_CLKSRC {DDR PLL} \
   CONFIG.PCW_DDR_PERIPHERAL_DIVISOR0 {2} \
   CONFIG.PCW_DDR_PORT0_HPR_ENABLE {0} \
   CONFIG.PCW_DDR_PORT1_HPR_ENABLE {0} \
   CONFIG.PCW_DDR_PORT2_HPR_ENABLE {0} \
   CONFIG.PCW_DDR_PORT3_HPR_ENABLE {0} \
   CONFIG.PCW_DDR_RAM_BASEADDR {0x00100000} \
   CONFIG.PCW_DDR_RAM_HIGHADDR {0x1FFFFFFF} \
   CONFIG.PCW_DDR_WRITE_TO_CRITICAL_PRIORITY_LEVEL {2} \
   CONFIG.PCW_DM_WIDTH {4} \
   CONFIG.PCW_DQS_WIDTH {4} \
   CONFIG.PCW_DQ_WIDTH {32} \
   CONFIG.PCW_ENET0_BASEADDR {0xE000B000} \
   CONFIG.PCW_ENET0_ENET0_IO {MIO 16 .. 27} \
   CONFIG.PCW_ENET0_GRP_MDIO_ENABLE {1} \
   CONFIG.PCW_ENET0_GRP_MDIO_IO {MIO 52 .. 53} \
   CONFIG.PCW_ENET0_HIGHADDR {0xE000BFFF} \
   CONFIG.PCW_ENET0_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_ENET0_PERIPHERAL_DIVISOR0 {8} \
   CONFIG.PCW_ENET0_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_ENET0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_ENET0_PERIPHERAL_FREQMHZ {1000 Mbps} \
   CONFIG.PCW_ENET0_RESET_ENABLE {0} \
   CONFIG.PCW_ENET1_BASEADDR {0xE000C000} \
   CONFIG.PCW_ENET1_GRP_MDIO_ENABLE {0} \
   CONFIG.PCW_ENET1_HIGHADDR {0xE000CFFF} \
   CONFIG.PCW_ENET1_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_ENET1_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_ENET1_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_ENET1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_ENET1_PERIPHERAL_FREQMHZ {1000 Mbps} \
   CONFIG.PCW_ENET1_RESET_ENABLE {0} \
   CONFIG.PCW_ENET_RESET_ENABLE {1} \
   CONFIG.PCW_ENET_RESET_POLARITY {Active Low} \
   CONFIG.PCW_ENET_RESET_SELECT {Share reset pin} \
   CONFIG.PCW_EN_4K_TIMER {0} \
   CONFIG.PCW_EN_CAN0 {0} \
   CONFIG.PCW_EN_CAN1 {0} \
   CONFIG.PCW_EN_CLK0_PORT {1} \
   CONFIG.PCW_EN_CLK1_PORT {0} \
   CONFIG.PCW_EN_CLK2_PORT {0} \
   CONFIG.PCW_EN_CLK3_PORT {0} \
   CONFIG.PCW_EN_CLKTRIG0_PORT {0} \
   CONFIG.PCW_EN_CLKTRIG1_PORT {0} \
   CONFIG.PCW_EN_CLKTRIG2_PORT {0} \
   CONFIG.PCW_EN_CLKTRIG3_PORT {0} \
   CONFIG.PCW_EN_DDR {1} \
   CONFIG.PCW_EN_EMIO_CAN0 {0} \
   CONFIG.PCW_EN_EMIO_CAN1 {0} \
   CONFIG.PCW_EN_EMIO_CD_SDIO0 {0} \
   CONFIG.PCW_EN_EMIO_CD_SDIO1 {0} \
   CONFIG.PCW_EN_EMIO_ENET0 {0} \
   CONFIG.PCW_EN_EMIO_ENET1 {0} \
   CONFIG.PCW_EN_EMIO_GPIO {0} \
   CONFIG.PCW_EN_EMIO_I2C0 {0} \
   CONFIG.PCW_EN_EMIO_I2C1 {0} \
   CONFIG.PCW_EN_EMIO_MODEM_UART0 {0} \
   CONFIG.PCW_EN_EMIO_MODEM_UART1 {0} \
   CONFIG.PCW_EN_EMIO_PJTAG {0} \
   CONFIG.PCW_EN_EMIO_SDIO0 {0} \
   CONFIG.PCW_EN_EMIO_SDIO1 {0} \
   CONFIG.PCW_EN_EMIO_SPI0 {0} \
   CONFIG.PCW_EN_EMIO_SPI1 {0} \
   CONFIG.PCW_EN_EMIO_SRAM_INT {0} \
   CONFIG.PCW_EN_EMIO_TRACE {0} \
   CONFIG.PCW_EN_EMIO_TTC0 {0} \
   CONFIG.PCW_EN_EMIO_TTC1 {0} \
   CONFIG.PCW_EN_EMIO_UART0 {0} \
   CONFIG.PCW_EN_EMIO_UART1 {0} \
   CONFIG.PCW_EN_EMIO_WDT {0} \
   CONFIG.PCW_EN_EMIO_WP_SDIO0 {0} \
   CONFIG.PCW_EN_EMIO_WP_SDIO1 {0} \
   CONFIG.PCW_EN_ENET0 {1} \
   CONFIG.PCW_EN_ENET1 {0} \
   CONFIG.PCW_EN_GPIO {1} \
   CONFIG.PCW_EN_I2C0 {0} \
   CONFIG.PCW_EN_I2C1 {0} \
   CONFIG.PCW_EN_MODEM_UART0 {0} \
   CONFIG.PCW_EN_MODEM_UART1 {0} \
   CONFIG.PCW_EN_PJTAG {0} \
   CONFIG.PCW_EN_PTP_ENET0 {0} \
   CONFIG.PCW_EN_PTP_ENET1 {0} \
   CONFIG.PCW_EN_QSPI {1} \
   CONFIG.PCW_EN_RST0_PORT {1} \
   CONFIG.PCW_EN_RST1_PORT {0} \
   CONFIG.PCW_EN_RST2_PORT {0} \
   CONFIG.PCW_EN_RST3_PORT {0} \
   CONFIG.PCW_EN_SDIO0 {1} \
   CONFIG.PCW_EN_SDIO1 {0} \
   CONFIG.PCW_EN_SMC {0} \
   CONFIG.PCW_EN_SPI0 {0} \
   CONFIG.PCW_EN_SPI1 {0} \
   CONFIG.PCW_EN_TRACE {0} \
   CONFIG.PCW_EN_TTC0 {0} \
   CONFIG.PCW_EN_TTC1 {0} \
   CONFIG.PCW_EN_UART0 {0} \
   CONFIG.PCW_EN_UART1 {1} \
   CONFIG.PCW_EN_USB0 {0} \
   CONFIG.PCW_EN_USB1 {0} \
   CONFIG.PCW_EN_WDT {0} \
   CONFIG.PCW_FCLK0_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_FCLK0_PERIPHERAL_DIVISOR0 {5} \
   CONFIG.PCW_FCLK0_PERIPHERAL_DIVISOR1 {4} \
   CONFIG.PCW_FCLK1_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_FCLK1_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_FCLK1_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_FCLK2_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_FCLK2_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_FCLK2_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_FCLK3_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_FCLK3_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_FCLK3_PERIPHERAL_DIVISOR1 {1} \
   CONFIG.PCW_FCLK_CLK0_BUF {TRUE} \
   CONFIG.PCW_FCLK_CLK1_BUF {FALSE} \
   CONFIG.PCW_FCLK_CLK2_BUF {FALSE} \
   CONFIG.PCW_FCLK_CLK3_BUF {FALSE} \
   CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_FPGA1_PERIPHERAL_FREQMHZ {150.000000} \
   CONFIG.PCW_FPGA2_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_FPGA3_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_FPGA_FCLK0_ENABLE {1} \
   CONFIG.PCW_FPGA_FCLK1_ENABLE {0} \
   CONFIG.PCW_FPGA_FCLK2_ENABLE {0} \
   CONFIG.PCW_FPGA_FCLK3_ENABLE {0} \
   CONFIG.PCW_GP0_EN_MODIFIABLE_TXN {1} \
   CONFIG.PCW_GP0_NUM_READ_THREADS {4} \
   CONFIG.PCW_GP0_NUM_WRITE_THREADS {4} \
   CONFIG.PCW_GP1_EN_MODIFIABLE_TXN {1} \
   CONFIG.PCW_GP1_NUM_READ_THREADS {4} \
   CONFIG.PCW_GP1_NUM_WRITE_THREADS {4} \
   CONFIG.PCW_GPIO_BASEADDR {0xE000A000} \
   CONFIG.PCW_GPIO_EMIO_GPIO_ENABLE {0} \
   CONFIG.PCW_GPIO_EMIO_GPIO_WIDTH {64} \
   CONFIG.PCW_GPIO_HIGHADDR {0xE000AFFF} \
   CONFIG.PCW_GPIO_MIO_GPIO_ENABLE {1} \
   CONFIG.PCW_GPIO_MIO_GPIO_IO {MIO} \
   CONFIG.PCW_GPIO_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_I2C0_BASEADDR {0xE0004000} \
   CONFIG.PCW_I2C0_GRP_INT_ENABLE {0} \
   CONFIG.PCW_I2C0_HIGHADDR {0xE0004FFF} \
   CONFIG.PCW_I2C0_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_I2C0_RESET_ENABLE {0} \
   CONFIG.PCW_I2C1_BASEADDR {0xE0005000} \
   CONFIG.PCW_I2C1_GRP_INT_ENABLE {0} \
   CONFIG.PCW_I2C1_HIGHADDR {0xE0005FFF} \
   CONFIG.PCW_I2C1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_I2C1_RESET_ENABLE {0} \
   CONFIG.PCW_I2C_PERIPHERAL_FREQMHZ {25} \
   CONFIG.PCW_I2C_RESET_ENABLE {1} \
   CONFIG.PCW_I2C_RESET_POLARITY {Active Low} \
   CONFIG.PCW_IMPORT_BOARD_PRESET {None} \
   CONFIG.PCW_INCLUDE_ACP_TRANS_CHECK {0} \
   CONFIG.PCW_INCLUDE_TRACE_BUFFER {0} \
   CONFIG.PCW_IOPLL_CTRL_FBDIV {30} \
   CONFIG.PCW_IO_IO_PLL_FREQMHZ {1000.000} \
   CONFIG.PCW_IRQ_F2P_INTR {1} \
   CONFIG.PCW_IRQ_F2P_MODE {DIRECT} \
   CONFIG.PCW_MIO_0_DIRECTION {inout} \
   CONFIG.PCW_MIO_0_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_0_PULLUP {disabled} \
   CONFIG.PCW_MIO_0_SLEW {slow} \
   CONFIG.PCW_MIO_10_DIRECTION {inout} \
   CONFIG.PCW_MIO_10_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_10_PULLUP {disabled} \
   CONFIG.PCW_MIO_10_SLEW {slow} \
   CONFIG.PCW_MIO_11_DIRECTION {inout} \
   CONFIG.PCW_MIO_11_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_11_PULLUP {disabled} \
   CONFIG.PCW_MIO_11_SLEW {slow} \
   CONFIG.PCW_MIO_12_DIRECTION {inout} \
   CONFIG.PCW_MIO_12_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_12_PULLUP {disabled} \
   CONFIG.PCW_MIO_12_SLEW {slow} \
   CONFIG.PCW_MIO_13_DIRECTION {inout} \
   CONFIG.PCW_MIO_13_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_13_PULLUP {disabled} \
   CONFIG.PCW_MIO_13_SLEW {slow} \
   CONFIG.PCW_MIO_14_DIRECTION {inout} \
   CONFIG.PCW_MIO_14_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_14_PULLUP {disabled} \
   CONFIG.PCW_MIO_14_SLEW {slow} \
   CONFIG.PCW_MIO_15_DIRECTION {inout} \
   CONFIG.PCW_MIO_15_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_15_PULLUP {disabled} \
   CONFIG.PCW_MIO_15_SLEW {slow} \
   CONFIG.PCW_MIO_16_DIRECTION {out} \
   CONFIG.PCW_MIO_16_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_16_PULLUP {disabled} \
   CONFIG.PCW_MIO_16_SLEW {fast} \
   CONFIG.PCW_MIO_17_DIRECTION {out} \
   CONFIG.PCW_MIO_17_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_17_PULLUP {disabled} \
   CONFIG.PCW_MIO_17_SLEW {fast} \
   CONFIG.PCW_MIO_18_DIRECTION {out} \
   CONFIG.PCW_MIO_18_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_18_PULLUP {disabled} \
   CONFIG.PCW_MIO_18_SLEW {fast} \
   CONFIG.PCW_MIO_19_DIRECTION {out} \
   CONFIG.PCW_MIO_19_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_19_PULLUP {disabled} \
   CONFIG.PCW_MIO_19_SLEW {fast} \
   CONFIG.PCW_MIO_1_DIRECTION {out} \
   CONFIG.PCW_MIO_1_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_1_PULLUP {disabled} \
   CONFIG.PCW_MIO_1_SLEW {fast} \
   CONFIG.PCW_MIO_20_DIRECTION {out} \
   CONFIG.PCW_MIO_20_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_20_PULLUP {disabled} \
   CONFIG.PCW_MIO_20_SLEW {fast} \
   CONFIG.PCW_MIO_21_DIRECTION {out} \
   CONFIG.PCW_MIO_21_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_21_PULLUP {disabled} \
   CONFIG.PCW_MIO_21_SLEW {fast} \
   CONFIG.PCW_MIO_22_DIRECTION {in} \
   CONFIG.PCW_MIO_22_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_22_PULLUP {disabled} \
   CONFIG.PCW_MIO_22_SLEW {fast} \
   CONFIG.PCW_MIO_23_DIRECTION {in} \
   CONFIG.PCW_MIO_23_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_23_PULLUP {disabled} \
   CONFIG.PCW_MIO_23_SLEW {fast} \
   CONFIG.PCW_MIO_24_DIRECTION {in} \
   CONFIG.PCW_MIO_24_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_24_PULLUP {disabled} \
   CONFIG.PCW_MIO_24_SLEW {fast} \
   CONFIG.PCW_MIO_25_DIRECTION {in} \
   CONFIG.PCW_MIO_25_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_25_PULLUP {disabled} \
   CONFIG.PCW_MIO_25_SLEW {fast} \
   CONFIG.PCW_MIO_26_DIRECTION {in} \
   CONFIG.PCW_MIO_26_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_26_PULLUP {disabled} \
   CONFIG.PCW_MIO_26_SLEW {fast} \
   CONFIG.PCW_MIO_27_DIRECTION {in} \
   CONFIG.PCW_MIO_27_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_27_PULLUP {disabled} \
   CONFIG.PCW_MIO_27_SLEW {fast} \
   CONFIG.PCW_MIO_28_DIRECTION {inout} \
   CONFIG.PCW_MIO_28_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_28_PULLUP {disabled} \
   CONFIG.PCW_MIO_28_SLEW {fast} \
   CONFIG.PCW_MIO_29_DIRECTION {inout} \
   CONFIG.PCW_MIO_29_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_29_PULLUP {disabled} \
   CONFIG.PCW_MIO_29_SLEW {fast} \
   CONFIG.PCW_MIO_2_DIRECTION {inout} \
   CONFIG.PCW_MIO_2_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_2_PULLUP {disabled} \
   CONFIG.PCW_MIO_2_SLEW {fast} \
   CONFIG.PCW_MIO_30_DIRECTION {inout} \
   CONFIG.PCW_MIO_30_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_30_PULLUP {disabled} \
   CONFIG.PCW_MIO_30_SLEW {fast} \
   CONFIG.PCW_MIO_31_DIRECTION {inout} \
   CONFIG.PCW_MIO_31_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_31_PULLUP {disabled} \
   CONFIG.PCW_MIO_31_SLEW {fast} \
   CONFIG.PCW_MIO_32_DIRECTION {inout} \
   CONFIG.PCW_MIO_32_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_32_PULLUP {disabled} \
   CONFIG.PCW_MIO_32_SLEW {fast} \
   CONFIG.PCW_MIO_33_DIRECTION {inout} \
   CONFIG.PCW_MIO_33_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_33_PULLUP {disabled} \
   CONFIG.PCW_MIO_33_SLEW {fast} \
   CONFIG.PCW_MIO_34_DIRECTION {inout} \
   CONFIG.PCW_MIO_34_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_34_PULLUP {disabled} \
   CONFIG.PCW_MIO_34_SLEW {fast} \
   CONFIG.PCW_MIO_35_DIRECTION {inout} \
   CONFIG.PCW_MIO_35_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_35_PULLUP {disabled} \
   CONFIG.PCW_MIO_35_SLEW {fast} \
   CONFIG.PCW_MIO_36_DIRECTION {inout} \
   CONFIG.PCW_MIO_36_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_36_PULLUP {disabled} \
   CONFIG.PCW_MIO_36_SLEW {fast} \
   CONFIG.PCW_MIO_37_DIRECTION {inout} \
   CONFIG.PCW_MIO_37_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_37_PULLUP {disabled} \
   CONFIG.PCW_MIO_37_SLEW {fast} \
   CONFIG.PCW_MIO_38_DIRECTION {inout} \
   CONFIG.PCW_MIO_38_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_38_PULLUP {disabled} \
   CONFIG.PCW_MIO_38_SLEW {fast} \
   CONFIG.PCW_MIO_39_DIRECTION {inout} \
   CONFIG.PCW_MIO_39_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_39_PULLUP {disabled} \
   CONFIG.PCW_MIO_39_SLEW {fast} \
   CONFIG.PCW_MIO_3_DIRECTION {inout} \
   CONFIG.PCW_MIO_3_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_3_PULLUP {disabled} \
   CONFIG.PCW_MIO_3_SLEW {fast} \
   CONFIG.PCW_MIO_40_DIRECTION {inout} \
   CONFIG.PCW_MIO_40_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_40_PULLUP {disabled} \
   CONFIG.PCW_MIO_40_SLEW {fast} \
   CONFIG.PCW_MIO_41_DIRECTION {inout} \
   CONFIG.PCW_MIO_41_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_41_PULLUP {disabled} \
   CONFIG.PCW_MIO_41_SLEW {fast} \
   CONFIG.PCW_MIO_42_DIRECTION {inout} \
   CONFIG.PCW_MIO_42_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_42_PULLUP {disabled} \
   CONFIG.PCW_MIO_42_SLEW {fast} \
   CONFIG.PCW_MIO_43_DIRECTION {inout} \
   CONFIG.PCW_MIO_43_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_43_PULLUP {disabled} \
   CONFIG.PCW_MIO_43_SLEW {fast} \
   CONFIG.PCW_MIO_44_DIRECTION {inout} \
   CONFIG.PCW_MIO_44_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_44_PULLUP {disabled} \
   CONFIG.PCW_MIO_44_SLEW {fast} \
   CONFIG.PCW_MIO_45_DIRECTION {inout} \
   CONFIG.PCW_MIO_45_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_45_PULLUP {disabled} \
   CONFIG.PCW_MIO_45_SLEW {fast} \
   CONFIG.PCW_MIO_46_DIRECTION {in} \
   CONFIG.PCW_MIO_46_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_46_PULLUP {disabled} \
   CONFIG.PCW_MIO_46_SLEW {slow} \
   CONFIG.PCW_MIO_47_DIRECTION {in} \
   CONFIG.PCW_MIO_47_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_47_PULLUP {disabled} \
   CONFIG.PCW_MIO_47_SLEW {slow} \
   CONFIG.PCW_MIO_48_DIRECTION {out} \
   CONFIG.PCW_MIO_48_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_48_PULLUP {disabled} \
   CONFIG.PCW_MIO_48_SLEW {slow} \
   CONFIG.PCW_MIO_49_DIRECTION {in} \
   CONFIG.PCW_MIO_49_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_49_PULLUP {disabled} \
   CONFIG.PCW_MIO_49_SLEW {slow} \
   CONFIG.PCW_MIO_4_DIRECTION {inout} \
   CONFIG.PCW_MIO_4_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_4_PULLUP {disabled} \
   CONFIG.PCW_MIO_4_SLEW {fast} \
   CONFIG.PCW_MIO_50_DIRECTION {inout} \
   CONFIG.PCW_MIO_50_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_50_PULLUP {disabled} \
   CONFIG.PCW_MIO_50_SLEW {slow} \
   CONFIG.PCW_MIO_51_DIRECTION {inout} \
   CONFIG.PCW_MIO_51_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_51_PULLUP {disabled} \
   CONFIG.PCW_MIO_51_SLEW {slow} \
   CONFIG.PCW_MIO_52_DIRECTION {out} \
   CONFIG.PCW_MIO_52_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_52_PULLUP {disabled} \
   CONFIG.PCW_MIO_52_SLEW {slow} \
   CONFIG.PCW_MIO_53_DIRECTION {inout} \
   CONFIG.PCW_MIO_53_IOTYPE {LVCMOS 1.8V} \
   CONFIG.PCW_MIO_53_PULLUP {disabled} \
   CONFIG.PCW_MIO_53_SLEW {slow} \
   CONFIG.PCW_MIO_5_DIRECTION {inout} \
   CONFIG.PCW_MIO_5_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_5_PULLUP {disabled} \
   CONFIG.PCW_MIO_5_SLEW {fast} \
   CONFIG.PCW_MIO_6_DIRECTION {out} \
   CONFIG.PCW_MIO_6_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_6_PULLUP {disabled} \
   CONFIG.PCW_MIO_6_SLEW {fast} \
   CONFIG.PCW_MIO_7_DIRECTION {out} \
   CONFIG.PCW_MIO_7_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_7_PULLUP {disabled} \
   CONFIG.PCW_MIO_7_SLEW {slow} \
   CONFIG.PCW_MIO_8_DIRECTION {out} \
   CONFIG.PCW_MIO_8_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_8_PULLUP {disabled} \
   CONFIG.PCW_MIO_8_SLEW {fast} \
   CONFIG.PCW_MIO_9_DIRECTION {inout} \
   CONFIG.PCW_MIO_9_IOTYPE {LVCMOS 3.3V} \
   CONFIG.PCW_MIO_9_PULLUP {disabled} \
   CONFIG.PCW_MIO_9_SLEW {slow} \
   CONFIG.PCW_MIO_PRIMITIVE {54} \
   CONFIG.PCW_MIO_TREE_PERIPHERALS {GPIO#Quad SPI Flash#Quad SPI Flash#Quad SPI Flash#Quad SPI Flash#Quad SPI Flash#Quad SPI Flash#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#Enet 0#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#GPIO#SD 0#SD 0#SD 0#SD 0#SD 0#SD 0#SD 0#SD 0#UART 1#UART 1#GPIO#GPIO#Enet 0#Enet 0} \
   CONFIG.PCW_MIO_TREE_SIGNALS {gpio[0]#qspi0_ss_b#qspi0_io[0]#qspi0_io[1]#qspi0_io[2]#qspi0_io[3]/HOLD_B#qspi0_sclk#gpio[7]#gpio[8]#gpio[9]#gpio[10]#gpio[11]#gpio[12]#gpio[13]#gpio[14]#gpio[15]#tx_clk#txd[0]#txd[1]#txd[2]#txd[3]#tx_ctl#rx_clk#rxd[0]#rxd[1]#rxd[2]#rxd[3]#rx_ctl#gpio[28]#gpio[29]#gpio[30]#gpio[31]#gpio[32]#gpio[33]#gpio[34]#gpio[35]#gpio[36]#gpio[37]#gpio[38]#gpio[39]#clk#cmd#data[0]#data[1]#data[2]#data[3]#wp#cd#tx#rx#gpio[50]#gpio[51]#mdc#mdio} \
   CONFIG.PCW_M_AXI_GP0_ENABLE_STATIC_REMAP {0} \
   CONFIG.PCW_M_AXI_GP0_ID_WIDTH {12} \
   CONFIG.PCW_M_AXI_GP0_SUPPORT_NARROW_BURST {0} \
   CONFIG.PCW_M_AXI_GP0_THREAD_ID_WIDTH {12} \
   CONFIG.PCW_M_AXI_GP1_ENABLE_STATIC_REMAP {0} \
   CONFIG.PCW_M_AXI_GP1_ID_WIDTH {12} \
   CONFIG.PCW_M_AXI_GP1_SUPPORT_NARROW_BURST {0} \
   CONFIG.PCW_M_AXI_GP1_THREAD_ID_WIDTH {12} \
   CONFIG.PCW_NAND_CYCLES_T_AR {1} \
   CONFIG.PCW_NAND_CYCLES_T_CLR {1} \
   CONFIG.PCW_NAND_CYCLES_T_RC {11} \
   CONFIG.PCW_NAND_CYCLES_T_REA {1} \
   CONFIG.PCW_NAND_CYCLES_T_RR {1} \
   CONFIG.PCW_NAND_CYCLES_T_WC {11} \
   CONFIG.PCW_NAND_CYCLES_T_WP {1} \
   CONFIG.PCW_NAND_GRP_D8_ENABLE {0} \
   CONFIG.PCW_NAND_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_NOR_CS0_T_CEOE {1} \
   CONFIG.PCW_NOR_CS0_T_PC {1} \
   CONFIG.PCW_NOR_CS0_T_RC {11} \
   CONFIG.PCW_NOR_CS0_T_TR {1} \
   CONFIG.PCW_NOR_CS0_T_WC {11} \
   CONFIG.PCW_NOR_CS0_T_WP {1} \
   CONFIG.PCW_NOR_CS0_WE_TIME {0} \
   CONFIG.PCW_NOR_CS1_T_CEOE {1} \
   CONFIG.PCW_NOR_CS1_T_PC {1} \
   CONFIG.PCW_NOR_CS1_T_RC {11} \
   CONFIG.PCW_NOR_CS1_T_TR {1} \
   CONFIG.PCW_NOR_CS1_T_WC {11} \
   CONFIG.PCW_NOR_CS1_T_WP {1} \
   CONFIG.PCW_NOR_CS1_WE_TIME {0} \
   CONFIG.PCW_NOR_GRP_A25_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_CS0_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_CS1_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_SRAM_CS0_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_SRAM_CS1_ENABLE {0} \
   CONFIG.PCW_NOR_GRP_SRAM_INT_ENABLE {0} \
   CONFIG.PCW_NOR_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_NOR_SRAM_CS0_T_CEOE {1} \
   CONFIG.PCW_NOR_SRAM_CS0_T_PC {1} \
   CONFIG.PCW_NOR_SRAM_CS0_T_RC {11} \
   CONFIG.PCW_NOR_SRAM_CS0_T_TR {1} \
   CONFIG.PCW_NOR_SRAM_CS0_T_WC {11} \
   CONFIG.PCW_NOR_SRAM_CS0_T_WP {1} \
   CONFIG.PCW_NOR_SRAM_CS0_WE_TIME {0} \
   CONFIG.PCW_NOR_SRAM_CS1_T_CEOE {1} \
   CONFIG.PCW_NOR_SRAM_CS1_T_PC {1} \
   CONFIG.PCW_NOR_SRAM_CS1_T_RC {11} \
   CONFIG.PCW_NOR_SRAM_CS1_T_TR {1} \
   CONFIG.PCW_NOR_SRAM_CS1_T_WC {11} \
   CONFIG.PCW_NOR_SRAM_CS1_T_WP {1} \
   CONFIG.PCW_NOR_SRAM_CS1_WE_TIME {0} \
   CONFIG.PCW_OVERRIDE_BASIC_CLOCK {0} \
   CONFIG.PCW_P2F_CAN0_INTR {0} \
   CONFIG.PCW_P2F_CAN1_INTR {0} \
   CONFIG.PCW_P2F_CTI_INTR {0} \
   CONFIG.PCW_P2F_DMAC0_INTR {0} \
   CONFIG.PCW_P2F_DMAC1_INTR {0} \
   CONFIG.PCW_P2F_DMAC2_INTR {0} \
   CONFIG.PCW_P2F_DMAC3_INTR {0} \
   CONFIG.PCW_P2F_DMAC4_INTR {0} \
   CONFIG.PCW_P2F_DMAC5_INTR {0} \
   CONFIG.PCW_P2F_DMAC6_INTR {0} \
   CONFIG.PCW_P2F_DMAC7_INTR {0} \
   CONFIG.PCW_P2F_DMAC_ABORT_INTR {0} \
   CONFIG.PCW_P2F_ENET0_INTR {0} \
   CONFIG.PCW_P2F_ENET1_INTR {0} \
   CONFIG.PCW_P2F_GPIO_INTR {0} \
   CONFIG.PCW_P2F_I2C0_INTR {0} \
   CONFIG.PCW_P2F_I2C1_INTR {0} \
   CONFIG.PCW_P2F_QSPI_INTR {0} \
   CONFIG.PCW_P2F_SDIO0_INTR {0} \
   CONFIG.PCW_P2F_SDIO1_INTR {0} \
   CONFIG.PCW_P2F_SMC_INTR {0} \
   CONFIG.PCW_P2F_SPI0_INTR {0} \
   CONFIG.PCW_P2F_SPI1_INTR {0} \
   CONFIG.PCW_P2F_UART0_INTR {0} \
   CONFIG.PCW_P2F_UART1_INTR {0} \
   CONFIG.PCW_P2F_USB0_INTR {0} \
   CONFIG.PCW_P2F_USB1_INTR {0} \
   CONFIG.PCW_PACKAGE_DDR_BOARD_DELAY0 {0.063} \
   CONFIG.PCW_PACKAGE_DDR_BOARD_DELAY1 {0.062} \
   CONFIG.PCW_PACKAGE_DDR_BOARD_DELAY2 {0.065} \
   CONFIG.PCW_PACKAGE_DDR_BOARD_DELAY3 {0.083} \
   CONFIG.PCW_PACKAGE_DDR_DQS_TO_CLK_DELAY_0 {-0.007} \
   CONFIG.PCW_PACKAGE_DDR_DQS_TO_CLK_DELAY_1 {-0.010} \
   CONFIG.PCW_PACKAGE_DDR_DQS_TO_CLK_DELAY_2 {-0.006} \
   CONFIG.PCW_PACKAGE_DDR_DQS_TO_CLK_DELAY_3 {-0.048} \
   CONFIG.PCW_PACKAGE_NAME {clg484} \
   CONFIG.PCW_PCAP_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_PCAP_PERIPHERAL_DIVISOR0 {5} \
   CONFIG.PCW_PCAP_PERIPHERAL_FREQMHZ {200} \
   CONFIG.PCW_PERIPHERAL_BOARD_PRESET {part0} \
   CONFIG.PCW_PJTAG_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_PLL_BYPASSMODE_ENABLE {0} \
   CONFIG.PCW_PRESET_BANK0_VOLTAGE {LVCMOS 3.3V} \
   CONFIG.PCW_PRESET_BANK1_VOLTAGE {LVCMOS 1.8V} \
   CONFIG.PCW_PS7_SI_REV {PRODUCTION} \
   CONFIG.PCW_QSPI_GRP_FBCLK_ENABLE {0} \
   CONFIG.PCW_QSPI_GRP_IO1_ENABLE {0} \
   CONFIG.PCW_QSPI_GRP_SINGLE_SS_ENABLE {1} \
   CONFIG.PCW_QSPI_GRP_SINGLE_SS_IO {MIO 1 .. 6} \
   CONFIG.PCW_QSPI_GRP_SS1_ENABLE {0} \
   CONFIG.PCW_QSPI_INTERNAL_HIGHADDRESS {0xFCFFFFFF} \
   CONFIG.PCW_QSPI_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_QSPI_PERIPHERAL_DIVISOR0 {5} \
   CONFIG.PCW_QSPI_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_QSPI_PERIPHERAL_FREQMHZ {200} \
   CONFIG.PCW_QSPI_QSPI_IO {MIO 1 .. 6} \
   CONFIG.PCW_SD0_GRP_CD_ENABLE {1} \
   CONFIG.PCW_SD0_GRP_CD_IO {MIO 47} \
   CONFIG.PCW_SD0_GRP_POW_ENABLE {0} \
   CONFIG.PCW_SD0_GRP_WP_ENABLE {1} \
   CONFIG.PCW_SD0_GRP_WP_IO {MIO 46} \
   CONFIG.PCW_SD0_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_SD0_SD0_IO {MIO 40 .. 45} \
   CONFIG.PCW_SD1_GRP_CD_ENABLE {0} \
   CONFIG.PCW_SD1_GRP_POW_ENABLE {0} \
   CONFIG.PCW_SD1_GRP_WP_ENABLE {0} \
   CONFIG.PCW_SD1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_SDIO0_BASEADDR {0xE0100000} \
   CONFIG.PCW_SDIO0_HIGHADDR {0xE0100FFF} \
   CONFIG.PCW_SDIO1_BASEADDR {0xE0101000} \
   CONFIG.PCW_SDIO1_HIGHADDR {0xE0101FFF} \
   CONFIG.PCW_SDIO_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_SDIO_PERIPHERAL_DIVISOR0 {20} \
   CONFIG.PCW_SDIO_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_SDIO_PERIPHERAL_VALID {1} \
   CONFIG.PCW_SINGLE_QSPI_DATA_MODE {x4} \
   CONFIG.PCW_SMC_CYCLE_T0 {NA} \
   CONFIG.PCW_SMC_CYCLE_T1 {NA} \
   CONFIG.PCW_SMC_CYCLE_T2 {NA} \
   CONFIG.PCW_SMC_CYCLE_T3 {NA} \
   CONFIG.PCW_SMC_CYCLE_T4 {NA} \
   CONFIG.PCW_SMC_CYCLE_T5 {NA} \
   CONFIG.PCW_SMC_CYCLE_T6 {NA} \
   CONFIG.PCW_SMC_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_SMC_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_SMC_PERIPHERAL_FREQMHZ {100} \
   CONFIG.PCW_SMC_PERIPHERAL_VALID {0} \
   CONFIG.PCW_SPI0_BASEADDR {0xE0006000} \
   CONFIG.PCW_SPI0_GRP_SS0_ENABLE {0} \
   CONFIG.PCW_SPI0_GRP_SS1_ENABLE {0} \
   CONFIG.PCW_SPI0_GRP_SS2_ENABLE {0} \
   CONFIG.PCW_SPI0_HIGHADDR {0xE0006FFF} \
   CONFIG.PCW_SPI0_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_SPI1_BASEADDR {0xE0007000} \
   CONFIG.PCW_SPI1_GRP_SS0_ENABLE {0} \
   CONFIG.PCW_SPI1_GRP_SS1_ENABLE {0} \
   CONFIG.PCW_SPI1_GRP_SS2_ENABLE {0} \
   CONFIG.PCW_SPI1_HIGHADDR {0xE0007FFF} \
   CONFIG.PCW_SPI1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_SPI_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_SPI_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_SPI_PERIPHERAL_FREQMHZ {166.666666} \
   CONFIG.PCW_SPI_PERIPHERAL_VALID {0} \
   CONFIG.PCW_S_AXI_ACP_ARUSER_VAL {31} \
   CONFIG.PCW_S_AXI_ACP_AWUSER_VAL {31} \
   CONFIG.PCW_S_AXI_ACP_ID_WIDTH {3} \
   CONFIG.PCW_S_AXI_GP0_ID_WIDTH {6} \
   CONFIG.PCW_S_AXI_GP1_ID_WIDTH {6} \
   CONFIG.PCW_S_AXI_HP0_DATA_WIDTH {32} \
   CONFIG.PCW_S_AXI_HP0_ID_WIDTH {6} \
   CONFIG.PCW_S_AXI_HP1_DATA_WIDTH {64} \
   CONFIG.PCW_S_AXI_HP1_ID_WIDTH {6} \
   CONFIG.PCW_S_AXI_HP2_DATA_WIDTH {32} \
   CONFIG.PCW_S_AXI_HP2_ID_WIDTH {6} \
   CONFIG.PCW_S_AXI_HP3_DATA_WIDTH {64} \
   CONFIG.PCW_S_AXI_HP3_ID_WIDTH {6} \
   CONFIG.PCW_TPIU_PERIPHERAL_CLKSRC {External} \
   CONFIG.PCW_TPIU_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TPIU_PERIPHERAL_FREQMHZ {200} \
   CONFIG.PCW_TRACE_BUFFER_CLOCK_DELAY {12} \
   CONFIG.PCW_TRACE_BUFFER_FIFO_SIZE {128} \
   CONFIG.PCW_TRACE_GRP_16BIT_ENABLE {0} \
   CONFIG.PCW_TRACE_GRP_2BIT_ENABLE {0} \
   CONFIG.PCW_TRACE_GRP_32BIT_ENABLE {0} \
   CONFIG.PCW_TRACE_GRP_4BIT_ENABLE {0} \
   CONFIG.PCW_TRACE_GRP_8BIT_ENABLE {0} \
   CONFIG.PCW_TRACE_INTERNAL_WIDTH {2} \
   CONFIG.PCW_TRACE_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_TRACE_PIPELINE_WIDTH {8} \
   CONFIG.PCW_TTC0_BASEADDR {0xE0104000} \
   CONFIG.PCW_TTC0_CLK0_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_TTC0_CLK0_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC0_CLK0_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC0_CLK1_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_TTC0_CLK1_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC0_CLK1_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC0_CLK2_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_TTC0_CLK2_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC0_CLK2_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC0_HIGHADDR {0xE0104fff} \
   CONFIG.PCW_TTC0_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_TTC0_TTC0_IO {<Select>} \
   CONFIG.PCW_TTC1_BASEADDR {0xE0105000} \
   CONFIG.PCW_TTC1_CLK0_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_TTC1_CLK0_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC1_CLK0_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC1_CLK1_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_TTC1_CLK1_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC1_CLK1_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC1_CLK2_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_TTC1_CLK2_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_TTC1_CLK2_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.PCW_TTC1_HIGHADDR {0xE0105fff} \
   CONFIG.PCW_TTC1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_TTC_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_UART0_BASEADDR {0xE0000000} \
   CONFIG.PCW_UART0_BAUD_RATE {115200} \
   CONFIG.PCW_UART0_GRP_FULL_ENABLE {0} \
   CONFIG.PCW_UART0_HIGHADDR {0xE0000FFF} \
   CONFIG.PCW_UART0_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_UART1_BASEADDR {0xE0001000} \
   CONFIG.PCW_UART1_BAUD_RATE {115200} \
   CONFIG.PCW_UART1_GRP_FULL_ENABLE {0} \
   CONFIG.PCW_UART1_HIGHADDR {0xE0001FFF} \
   CONFIG.PCW_UART1_PERIPHERAL_ENABLE {1} \
   CONFIG.PCW_UART1_UART1_IO {MIO 48 .. 49} \
   CONFIG.PCW_UART_PERIPHERAL_CLKSRC {IO PLL} \
   CONFIG.PCW_UART_PERIPHERAL_DIVISOR0 {20} \
   CONFIG.PCW_UART_PERIPHERAL_FREQMHZ {50} \
   CONFIG.PCW_UART_PERIPHERAL_VALID {1} \
   CONFIG.PCW_UIPARAM_ACT_DDR_FREQ_MHZ {533.333374} \
   CONFIG.PCW_UIPARAM_DDR_ADV_ENABLE {0} \
   CONFIG.PCW_UIPARAM_DDR_AL {0} \
   CONFIG.PCW_UIPARAM_DDR_BANK_ADDR_COUNT {3} \
   CONFIG.PCW_UIPARAM_DDR_BL {8} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY0 {0.41} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY1 {0.411} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY2 {0.341} \
   CONFIG.PCW_UIPARAM_DDR_BOARD_DELAY3 {0.358} \
   CONFIG.PCW_UIPARAM_DDR_BUS_WIDTH {32 Bit} \
   CONFIG.PCW_UIPARAM_DDR_CL {7} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_0_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_0_PACKAGE_LENGTH {61.0905} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_0_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_1_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_1_PACKAGE_LENGTH {61.0905} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_1_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_2_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_2_PACKAGE_LENGTH {61.0905} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_2_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_3_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_3_PACKAGE_LENGTH {61.0905} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_3_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_CLOCK_STOP_EN {0} \
   CONFIG.PCW_UIPARAM_DDR_COL_ADDR_COUNT {10} \
   CONFIG.PCW_UIPARAM_DDR_CWL {6} \
   CONFIG.PCW_UIPARAM_DDR_DEVICE_CAPACITY {2048 MBits} \
   CONFIG.PCW_UIPARAM_DDR_DQS_0_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQS_0_PACKAGE_LENGTH {68.4725} \
   CONFIG.PCW_UIPARAM_DDR_DQS_0_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQS_1_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQS_1_PACKAGE_LENGTH {71.086} \
   CONFIG.PCW_UIPARAM_DDR_DQS_1_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQS_2_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQS_2_PACKAGE_LENGTH {66.794} \
   CONFIG.PCW_UIPARAM_DDR_DQS_2_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQS_3_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQS_3_PACKAGE_LENGTH {108.7385} \
   CONFIG.PCW_UIPARAM_DDR_DQS_3_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_0 {0.025} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_1 {0.028} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_2 {0.001} \
   CONFIG.PCW_UIPARAM_DDR_DQS_TO_CLK_DELAY_3 {0.001} \
   CONFIG.PCW_UIPARAM_DDR_DQ_0_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQ_0_PACKAGE_LENGTH {64.1705} \
   CONFIG.PCW_UIPARAM_DDR_DQ_0_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQ_1_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQ_1_PACKAGE_LENGTH {63.686} \
   CONFIG.PCW_UIPARAM_DDR_DQ_1_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQ_2_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQ_2_PACKAGE_LENGTH {68.46} \
   CONFIG.PCW_UIPARAM_DDR_DQ_2_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DQ_3_LENGTH_MM {0} \
   CONFIG.PCW_UIPARAM_DDR_DQ_3_PACKAGE_LENGTH {105.4895} \
   CONFIG.PCW_UIPARAM_DDR_DQ_3_PROPOGATION_DELAY {160} \
   CONFIG.PCW_UIPARAM_DDR_DRAM_WIDTH {16 Bits} \
   CONFIG.PCW_UIPARAM_DDR_ECC {Disabled} \
   CONFIG.PCW_UIPARAM_DDR_ENABLE {1} \
   CONFIG.PCW_UIPARAM_DDR_FREQ_MHZ {533.333313} \
   CONFIG.PCW_UIPARAM_DDR_HIGH_TEMP {Normal (0-85)} \
   CONFIG.PCW_UIPARAM_DDR_MEMORY_TYPE {DDR 3} \
   CONFIG.PCW_UIPARAM_DDR_PARTNO {MT41J128M16 HA-15E} \
   CONFIG.PCW_UIPARAM_DDR_ROW_ADDR_COUNT {14} \
   CONFIG.PCW_UIPARAM_DDR_SPEED_BIN {DDR3_1066F} \
   CONFIG.PCW_UIPARAM_DDR_TRAIN_DATA_EYE {1} \
   CONFIG.PCW_UIPARAM_DDR_TRAIN_READ_GATE {1} \
   CONFIG.PCW_UIPARAM_DDR_TRAIN_WRITE_LEVEL {1} \
   CONFIG.PCW_UIPARAM_DDR_T_FAW {45.0} \
   CONFIG.PCW_UIPARAM_DDR_T_RAS_MIN {36.0} \
   CONFIG.PCW_UIPARAM_DDR_T_RC {49.5} \
   CONFIG.PCW_UIPARAM_DDR_T_RCD {7} \
   CONFIG.PCW_UIPARAM_DDR_T_RP {7} \
   CONFIG.PCW_UIPARAM_DDR_USE_INTERNAL_VREF {1} \
   CONFIG.PCW_UIPARAM_GENERATE_SUMMARY {NA} \
   CONFIG.PCW_USB0_BASEADDR {0xE0102000} \
   CONFIG.PCW_USB0_HIGHADDR {0xE0102fff} \
   CONFIG.PCW_USB0_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_USB0_PERIPHERAL_FREQMHZ {60} \
   CONFIG.PCW_USB0_RESET_ENABLE {0} \
   CONFIG.PCW_USB0_USB0_IO {<Select>} \
   CONFIG.PCW_USB1_BASEADDR {0xE0103000} \
   CONFIG.PCW_USB1_HIGHADDR {0xE0103fff} \
   CONFIG.PCW_USB1_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_USB1_PERIPHERAL_FREQMHZ {60} \
   CONFIG.PCW_USB1_RESET_ENABLE {0} \
   CONFIG.PCW_USB_RESET_ENABLE {1} \
   CONFIG.PCW_USB_RESET_POLARITY {Active Low} \
   CONFIG.PCW_USB_RESET_SELECT {<Select>} \
   CONFIG.PCW_USE_AXI_FABRIC_IDLE {0} \
   CONFIG.PCW_USE_AXI_NONSECURE {0} \
   CONFIG.PCW_USE_CORESIGHT {0} \
   CONFIG.PCW_USE_CROSS_TRIGGER {0} \
   CONFIG.PCW_USE_CR_FABRIC {1} \
   CONFIG.PCW_USE_DDR_BYPASS {0} \
   CONFIG.PCW_USE_DEBUG {0} \
   CONFIG.PCW_USE_DEFAULT_ACP_USER_VAL {0} \
   CONFIG.PCW_USE_DMA0 {0} \
   CONFIG.PCW_USE_DMA1 {0} \
   CONFIG.PCW_USE_DMA2 {0} \
   CONFIG.PCW_USE_DMA3 {0} \
   CONFIG.PCW_USE_EXPANDED_IOP {0} \
   CONFIG.PCW_USE_EXPANDED_PS_SLCR_REGISTERS {0} \
   CONFIG.PCW_USE_FABRIC_INTERRUPT {1} \
   CONFIG.PCW_USE_HIGH_OCM {0} \
   CONFIG.PCW_USE_M_AXI_GP0 {1} \
   CONFIG.PCW_USE_M_AXI_GP1 {0} \
   CONFIG.PCW_USE_PROC_EVENT_BUS {0} \
   CONFIG.PCW_USE_PS_SLCR_REGISTERS {0} \
   CONFIG.PCW_USE_S_AXI_ACP {0} \
   CONFIG.PCW_USE_S_AXI_GP0 {0} \
   CONFIG.PCW_USE_S_AXI_GP1 {0} \
   CONFIG.PCW_USE_S_AXI_HP0 {1} \
   CONFIG.PCW_USE_S_AXI_HP1 {0} \
   CONFIG.PCW_USE_S_AXI_HP2 {0} \
   CONFIG.PCW_USE_S_AXI_HP3 {0} \
   CONFIG.PCW_USE_TRACE {0} \
   CONFIG.PCW_USE_TRACE_DATA_EDGE_DETECTOR {0} \
   CONFIG.PCW_VALUE_SILVERSION {3} \
   CONFIG.PCW_WDT_PERIPHERAL_CLKSRC {CPU_1X} \
   CONFIG.PCW_WDT_PERIPHERAL_DIVISOR0 {1} \
   CONFIG.PCW_WDT_PERIPHERAL_ENABLE {0} \
   CONFIG.PCW_WDT_PERIPHERAL_FREQMHZ {133.333333} \
   CONFIG.preset {ZedBoard} \
 ] $processing_system7_0

  # Create instance: rst_ps7_0_200M, and set properties
  set rst_ps7_0_200M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rst_ps7_0_200M ]

  # Create interface connections
  connect_bd_intf_net -intf_net BRAM_INPUT_ACCEL_PORT_1 [get_bd_intf_pins bram/BRAM_INPUT_ACCEL_PORT] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_INPUT]
  connect_bd_intf_net -intf_net BRAM_OUTPUT_ACCEL_PORT_1 [get_bd_intf_pins bram/BRAM_OUTPUT_ACCEL_PORT] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_OUTPUT]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_00_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_00] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER00]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_01_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_01] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER01]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_02_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_02] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER02]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_03_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_03] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER03]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_04_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_04] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER04]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_05_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_05] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER05]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_06_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_06] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER06]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_08_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_08] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER08]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_09_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_09] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER09]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_10_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_10] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER10]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_13_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_13] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER13]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_16_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_16] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER16]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_18_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_18] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER18]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_20_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_20] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER20]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_23_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_23] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER23]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_25_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_25] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER25]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_28_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_28] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER28]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_29_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_29] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER29]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_31_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_31] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER31]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_55_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_55] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER55]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_57_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_57] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER57]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_59_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_59] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER59]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_61_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_61] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER61]
  connect_bd_intf_net -intf_net BRAM_PORT_FILTER_63_1 [get_bd_intf_pins bram/BRAM_PORT_FILTER_63] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER63]
  connect_bd_intf_net -intf_net axi_cdma_0_M_AXI [get_bd_intf_pins axi_cdma_0/M_AXI] [get_bd_intf_pins axi_crossbar_1/S00_AXI]
  connect_bd_intf_net -intf_net axi_crossbar_0_M00_AXI [get_bd_intf_pins axi_crossbar_0/M00_AXI] [get_bd_intf_pins conv_accelerator_wra_0/S_AXI_LITE]
  connect_bd_intf_net -intf_net axi_crossbar_0_M01_AXI [get_bd_intf_pins axi_cdma_0/S_AXI_LITE] [get_bd_intf_pins axi_crossbar_0/M01_AXI]
  connect_bd_intf_net -intf_net axi_crossbar_1_M00_AXI [get_bd_intf_pins axi_crossbar_1/M00_AXI] [get_bd_intf_pins axi_protocol_convert_3/S_AXI]
  connect_bd_intf_net -intf_net axi_crossbar_1_M01_AXI [get_bd_intf_pins axi_crossbar_1/M01_AXI] [get_bd_intf_pins bram/S_AXI_BRAM]
  connect_bd_intf_net -intf_net axi_protocol_convert_0_M_AXI [get_bd_intf_pins axi_crossbar_0/S00_AXI] [get_bd_intf_pins axi_protocol_convert_0/M_AXI]
  connect_bd_intf_net -intf_net axi_protocol_convert_3_M_AXI [get_bd_intf_pins axi_protocol_convert_3/M_AXI] [get_bd_intf_pins processing_system7_0/S_AXI_HP0]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER07 [get_bd_intf_pins bram/BRAM_PORT_FILTER_07] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER07]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER11 [get_bd_intf_pins bram/BRAM_PORT_FILTER_11] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER11]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER12 [get_bd_intf_pins bram/BRAM_PORT_FILTER_12] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER12]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER14 [get_bd_intf_pins bram/BRAM_PORT_FILTER_14] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER14]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER15 [get_bd_intf_pins bram/BRAM_PORT_FILTER_15] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER15]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER17 [get_bd_intf_pins bram/BRAM_PORT_FILTER_17] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER17]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER19 [get_bd_intf_pins bram/BRAM_PORT_FILTER_19] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER19]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER21 [get_bd_intf_pins bram/BRAM_PORT_FILTER_21] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER21]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER22 [get_bd_intf_pins bram/BRAM_PORT_FILTER_22] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER22]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER24 [get_bd_intf_pins bram/BRAM_PORT_FILTER_24] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER24]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER26 [get_bd_intf_pins bram/BRAM_PORT_FILTER_26] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER26]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER27 [get_bd_intf_pins bram/BRAM_PORT_FILTER_27] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER27]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER30 [get_bd_intf_pins bram/BRAM_PORT_FILTER_30] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER30]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER32 [get_bd_intf_pins bram/BRAM_PORT_FILTER_32] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER32]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER33 [get_bd_intf_pins bram/BRAM_PORT_FILTER_33] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER33]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER34 [get_bd_intf_pins bram/BRAM_PORT_FILTER_34] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER34]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER35 [get_bd_intf_pins bram/BRAM_PORT_FILTER_35] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER35]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER36 [get_bd_intf_pins bram/BRAM_PORT_FILTER_36] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER36]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER37 [get_bd_intf_pins bram/BRAM_PORT_FILTER_37] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER37]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER38 [get_bd_intf_pins bram/BRAM_PORT_FILTER_38] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER38]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER39 [get_bd_intf_pins bram/BRAM_PORT_FILTER_39] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER39]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER40 [get_bd_intf_pins bram/BRAM_PORT_FILTER_40] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER40]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER41 [get_bd_intf_pins bram/BRAM_PORT_FILTER_41] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER41]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER42 [get_bd_intf_pins bram/BRAM_PORT_FILTER_42] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER42]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER43 [get_bd_intf_pins bram/BRAM_PORT_FILTER_43] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER43]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER44 [get_bd_intf_pins bram/BRAM_PORT_FILTER_44] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER44]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER45 [get_bd_intf_pins bram/BRAM_PORT_FILTER_45] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER45]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER46 [get_bd_intf_pins bram/BRAM_PORT_FILTER_46] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER46]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER47 [get_bd_intf_pins bram/BRAM_PORT_FILTER_47] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER47]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER48 [get_bd_intf_pins bram/BRAM_PORT_FILTER_48] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER48]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER49 [get_bd_intf_pins bram/BRAM_PORT_FILTER_49] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER49]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER50 [get_bd_intf_pins bram/BRAM_PORT_FILTER_50] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER50]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER51 [get_bd_intf_pins bram/BRAM_PORT_FILTER_51] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER51]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER52 [get_bd_intf_pins bram/BRAM_PORT_FILTER_52] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER52]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER53 [get_bd_intf_pins bram/BRAM_PORT_FILTER_53] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER53]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER54 [get_bd_intf_pins bram/BRAM_PORT_FILTER_54] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER54]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER56 [get_bd_intf_pins bram/BRAM_PORT_FILTER_56] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER56]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER58 [get_bd_intf_pins bram/BRAM_PORT_FILTER_58] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER58]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER60 [get_bd_intf_pins bram/BRAM_PORT_FILTER_60] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER60]
  connect_bd_intf_net -intf_net conv_accelerator_wra_0_BRAM_FILTER62 [get_bd_intf_pins bram/BRAM_PORT_FILTER_62] [get_bd_intf_pins conv_accelerator_wra_0/BRAM_FILTER62]
  connect_bd_intf_net -intf_net processing_system7_0_DDR [get_bd_intf_ports DDR] [get_bd_intf_pins processing_system7_0/DDR]
  connect_bd_intf_net -intf_net processing_system7_0_FIXED_IO [get_bd_intf_ports FIXED_IO] [get_bd_intf_pins processing_system7_0/FIXED_IO]
  connect_bd_intf_net -intf_net processing_system7_0_M_AXI_GP0 [get_bd_intf_pins axi_protocol_convert_0/S_AXI] [get_bd_intf_pins processing_system7_0/M_AXI_GP0]

  # Create port connections
  connect_bd_net -net axi_cdma_0_cdma_introut [get_bd_pins axi_cdma_0/cdma_introut] [get_bd_pins processing_system7_0/IRQ_F2P]
  connect_bd_net -net conv_accelerator_wra_0_accelerator_controls_activation_bram [get_bd_pins bram/accelerator_controls_input_bram] [get_bd_pins conv_accelerator_wra_0/accelerator_controls_activation_bram]
  connect_bd_net -net invert_filter_banks_1 [get_bd_pins bram/invert_filter_banks] [get_bd_pins conv_accelerator_wra_0/invert_filter_banks]
  connect_bd_net -net invert_output_banks_1 [get_bd_pins bram/invert_output_banks] [get_bd_pins conv_accelerator_wra_0/invert_output_banks]
  connect_bd_net -net processing_system7_0_FCLK_CLK0 [get_bd_pins axi_cdma_0/m_axi_aclk] [get_bd_pins axi_cdma_0/s_axi_lite_aclk] [get_bd_pins axi_crossbar_0/aclk] [get_bd_pins axi_crossbar_1/aclk] [get_bd_pins axi_protocol_convert_0/aclk] [get_bd_pins axi_protocol_convert_3/aclk] [get_bd_pins bram/aclk_0] [get_bd_pins conv_accelerator_wra_0/S_AXI_LITE_ACLK] [get_bd_pins processing_system7_0/FCLK_CLK0] [get_bd_pins processing_system7_0/M_AXI_GP0_ACLK] [get_bd_pins processing_system7_0/S_AXI_HP0_ACLK] [get_bd_pins rst_ps7_0_200M/slowest_sync_clk]
  connect_bd_net -net processing_system7_0_FCLK_RESET0_N [get_bd_pins processing_system7_0/FCLK_RESET0_N] [get_bd_pins rst_ps7_0_200M/ext_reset_in]
  connect_bd_net -net rst_ps7_0_100M_peripheral_aresetn [get_bd_pins axi_cdma_0/s_axi_lite_aresetn] [get_bd_pins axi_crossbar_0/aresetn] [get_bd_pins axi_crossbar_1/aresetn] [get_bd_pins axi_protocol_convert_0/aresetn] [get_bd_pins axi_protocol_convert_3/aresetn] [get_bd_pins bram/aresetn_0] [get_bd_pins conv_accelerator_wra_0/S_AXI_LITE_ARESETN] [get_bd_pins rst_ps7_0_200M/peripheral_aresetn]

  # Create address segments
  assign_bd_address -offset 0x40000000 -range 0x00080000 -target_address_space [get_bd_addr_spaces axi_cdma_0/Data] [get_bd_addr_segs bram/axi_bram_ctrl_0/S_AXI/Mem0] -force
  assign_bd_address -offset 0x00000000 -range 0x20000000 -target_address_space [get_bd_addr_spaces axi_cdma_0/Data] [get_bd_addr_segs processing_system7_0/S_AXI_HP0/HP0_DDR_LOWOCM] -force
  assign_bd_address -offset 0x7E200000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs axi_cdma_0/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x4C000000 -range 0x00010000 -target_address_space [get_bd_addr_spaces processing_system7_0/Data] [get_bd_addr_segs conv_accelerator_wra_0/S_AXI_LITE/reg0] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


