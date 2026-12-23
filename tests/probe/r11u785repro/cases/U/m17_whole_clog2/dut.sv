// pass 785 grid U: a module-scope ternary arm, whole-signal Lhs (pair of m16)
module top #(parameter int P = 0) (input logic [31:0] a, output logic [31:0] o2);
  logic [31:0] arr;
  assign arr = (P == 0) ? $clog2(33) : '0;
endmodule
