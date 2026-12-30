// abstains: a select index that is an operation (golden folds the index;
// UtdSV sctag_snpdp `instr0[`JBI_HDR_SZ-1]`)
module top(input logic [3:0] v);
  foo u1(.x(v[4-1]));
endmodule
