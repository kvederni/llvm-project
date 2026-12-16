//===----------------------------------------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
///
/// \file
/// RISC-V enums generated into RISCVGenSearchableTables.inc. These enums are
/// private to the backend, so they use the target's own searchable-tables run
/// instead of a shared llvm/IR/<Target>Enums.inc.
///
//===----------------------------------------------------------------------===//

//===----------------------------------------------------------------------===//
// Floating-point rounding modes (the frm instruction field and CSR).
//===----------------------------------------------------------------------===//

// An enumerator of RISCVFPRndMode::RoundingMode.
class RISCVFPRndModeEnumerator<string name, int value> {
  string Name = name;
  // Use a full-width key so lookup can reject immediates before narrowing them.
  bits<64> Value = value;
}

// A valid rounding-mode encoding, with its assembly spelling.
class RISCVFPRndModeCase<string name, int value>
    : RISCVFPRndModeEnumerator<name, value> {
  string AsmName = !tolower(name);
}

def RISCVFPRndModeRNE : RISCVFPRndModeCase<"RNE", 0>;
def RISCVFPRndModeRTZ : RISCVFPRndModeCase<"RTZ", 1>;
def RISCVFPRndModeRDN : RISCVFPRndModeCase<"RDN", 2>;
def RISCVFPRndModeRUP : RISCVFPRndModeCase<"RUP", 3>;
def RISCVFPRndModeRMM : RISCVFPRndModeCase<"RMM", 4>;
def RISCVFPRndModeDYN : RISCVFPRndModeCase<"DYN", 7>;

// Not an encoding: used when an operation has no rounding mode. It is not in
// RoundingModeTable, so it has no spelling and is not a valid encoding.
def RISCVFPRndModeInvalid : RISCVFPRndModeEnumerator<"Invalid", 8>;

def RoundingMode : GenericEnum {
  let FilterClass = "RISCVFPRndModeEnumerator";
  let NameField = "Name";
  let ValueField = "Value";
}

def RoundingModeTable : GenericTable {
  let FilterClass = "RISCVFPRndModeCase";
  let CppTypeName = "RoundingModeInfo";
  let Fields = ["Value", "AsmName"];
  let PrimaryKey = ["Value"];
  let PrimaryKeyName = "lookupRoundingMode";
}

def lookupRoundingModeByAsmName : SearchIndex {
  let Table = RoundingModeTable;
  let Key = ["AsmName"];
}
