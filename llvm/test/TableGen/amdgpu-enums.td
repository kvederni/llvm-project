// RUN: llvm-tblgen -gen-searchable-tables -DLLVM_ENUMS_GEN -I %p/../../include %s \
// RUN:   | FileCheck %s --check-prefix=MFMA
// RUN: llvm-tblgen -print-records -I %p/../../include %s \
// RUN:   | FileCheck %s --check-prefix=RECORDS

// AMDGPUEnums.inc is generated from AMDGPUEnums.td with LLVM_ENUMS_GEN defined.
// Without it (as in MLIR ROCDL) only the records are visible.
include "llvm/IR/AMDGPUEnums.td"

// AMDGPU MFMA scale formats: an unscoped enum without a fixed underlying type,
// and a table with a non-key data field.
// MFMA-LABEL: #ifdef GET_MFMAScaleFormats_DECL
// MFMA-NEXT: enum MFMAScaleFormats {
// MFMA-NEXT:   FP4_E2M1 = 4,
// MFMA-NEXT:   FP6_E2M3 = 2,
// MFMA-NEXT:   FP6_E3M2 = 3,
// MFMA-NEXT:   FP8_E4M3 = 0,
// MFMA-NEXT:   FP8_E5M2 = 1,
// MFMA-NEXT: };
// MFMA-LABEL: #ifdef GET_MFMAScaleFormatTable_IMPL
// MFMA: constexpr MFMAScaleFormatInfo MFMAScaleFormatTable[] = {
// MFMA-NEXT: { 0x0, 0x8 },
// MFMA-NEXT: { 0x1, 0x8 },
// MFMA-NEXT: { 0x2, 0x6 },
// MFMA-NEXT: { 0x3, 0x6 },
// MFMA-NEXT: { 0x4, 0x4 },
// MFMA-NEXT: };
// MFMA: const MFMAScaleFormatInfo *lookupMFMAScaleFormat(uint64_t Value) {

// The shared case list is ordered by value, not by record name.
def MFMAScaleFormatOrder { list<string> Names = !foreach(format, AMDGPUMFMAScaleFormats, format.Name); }

// RECORDS-NOT: GenericEnum
// RECORDS-LABEL: def MFMAScaleFormatOrder {
// RECORDS-NEXT: list<string> Names = ["FP8_E4M3", "FP8_E5M2", "FP6_E2M3", "FP6_E3M2", "FP4_E2M1"];
