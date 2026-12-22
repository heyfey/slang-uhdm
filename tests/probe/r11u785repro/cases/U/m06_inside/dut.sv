// pass 785 grid U: a module-scope ternary arm folded at a bound Lhs
module top #(parameter int P = 0) (input logic [31:0] a, output logic [31:0] o2);
  assign o2 = (P == 0) ? (32'd2 inside {32'd1, 32'd2}) : '0;
endmodule
