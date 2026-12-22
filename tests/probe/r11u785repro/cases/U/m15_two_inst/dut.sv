// pass 785 grid U: a module-scope ternary arm folded at a bound Lhs, two instances
module sub #(parameter int P = 0) (output logic [31:0] o2);
  assign o2 = (P == 0) ? $clog2(33) : 32'd1;
endmodule
module top (output logic [31:0] o2, output logic [31:0] o3);
  sub #(.P(0)) u0 (.o2(o2));
  sub #(.P(1)) u1 (.o2(o3));
endmodule
