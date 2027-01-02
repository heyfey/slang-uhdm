// UtdSV sctag_snpdp.v `.q(instr0[`JBI_HDR_SZ-1])` at a module no file
// defines: a select whose index is an operation over literals.  Golden writes
// the stub with a bit_select whose index is folded to one constant; the stub's
// gate refuses the operation index (§ stubReducedActualWritten866 a05), and a
// known child's writer is not golden's there either (pass 882's residues).
module top(input [31:0] v, output y);
  foo u1(.x(v[22-1]), .y(y));
endmodule
