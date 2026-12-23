module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  localparam T = S + 1;
  assign o = S + T;
endmodule
module dut(output [31:0] o0, o1, o2);
  c u0(o0);
  c u1(o1);
  c u2(o2);
  defparam u0.W = 6;
  defparam u2.W = 8'd9;
endmodule
