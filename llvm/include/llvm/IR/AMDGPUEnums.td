//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
///
/// \file
/// AMDGPU enum definitions shared by the AMDGPU backend and the MLIR ROCDL
/// dialect. The C++ enums are generated into AMDGPUEnums.inc.
///
//===----------------------------------------------------------------------===//

#ifndef LLVM_IR_AMDGPUENUMS_TD
#define LLVM_IR_AMDGPUENUMS_TD

// Matrix formats selected by the cbsz/blgp operands of F8F6F4 MFMA operations.
class AMDGPUMFMAScaleFormatCase<string name, int value, int numRegs> {
  string Name = name;
  // Use a full-width key so lookup can reject immediates before narrowing them.
  bits<64> Value = value;
  string AsmName = !tolower(name);
  // Number of 32-bit registers that hold an MFMA source in this format.
  bits<8> NumRegs = numRegs;
}

def AMDGPUMFMAScaleFormatFP8E4M3 : AMDGPUMFMAScaleFormatCase<"FP8_E4M3", 0, 8>;
def AMDGPUMFMAScaleFormatFP8E5M2 : AMDGPUMFMAScaleFormatCase<"FP8_E5M2", 1, 8>;
def AMDGPUMFMAScaleFormatFP6E2M3 : AMDGPUMFMAScaleFormatCase<"FP6_E2M3", 2, 6>;
def AMDGPUMFMAScaleFormatFP6E3M2 : AMDGPUMFMAScaleFormatCase<"FP6_E3M2", 3, 6>;
def AMDGPUMFMAScaleFormatFP4E2M1 : AMDGPUMFMAScaleFormatCase<"FP4_E2M1", 4, 4>;

// !instances orders records by name; sort the cases by value instead.
defvar AMDGPUMFMAScaleFormats = !sort(format, !instances<AMDGPUMFMAScaleFormatCase>(), format.Value);

// C++ generation declarations. LLVM_ENUMS_GEN is defined only by the
// llvm_enums_gen run that generates AMDGPUEnums.inc; MLIR only needs the cases.
#ifdef LLVM_ENUMS_GEN

include "llvm/TableGen/SearchableTable.td"

// Unscoped, with no fixed underlying type: the backend compares the
// enumerators with raw operand immediates.
def MFMAScaleFormats : GenericEnum {
  let FilterClass = "AMDGPUMFMAScaleFormatCase";
  let NameField = "Name";
  let ValueField = "Value";
}

def MFMAScaleFormatTable : GenericTable {
  let FilterClass = "AMDGPUMFMAScaleFormatCase";
  let CppTypeName = "MFMAScaleFormatInfo";
  let Fields = ["Value", "NumRegs"];
  let PrimaryKey = ["Value"];
  let PrimaryKeyName = "lookupMFMAScaleFormat";
}

#endif // LLVM_ENUMS_GEN

#endif // LLVM_IR_AMDGPUENUMS_TD
