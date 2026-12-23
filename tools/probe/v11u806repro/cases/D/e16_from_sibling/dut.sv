module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module s;
  defparam dut.u.W = 6;
endmodule
module dut(output [31:0] o);
  c u(o);
  s k();
endmodule
