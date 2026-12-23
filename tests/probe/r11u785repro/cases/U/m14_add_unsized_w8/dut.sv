// pass 785 grid U: a module-scope ternary arm folded at a bound Lhs
module top #(parameter int P = 0) (input logic [31:0] a, output logic [7:0] o2);
  assign o2 = (P == 0) ? (200 + 100) : '0;
endmodule
