module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module m(output [31:0] o);
  c u(o);
endmodule
module dut(output [31:0] o);
  m k(o);
  defparam k.u.W = 6;
endmodule
