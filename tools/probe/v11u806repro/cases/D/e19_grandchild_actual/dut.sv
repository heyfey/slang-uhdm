module g #(parameter Q = 1)(output [31:0] o);
  assign o = Q;
endmodule
module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  g #(.Q(S)) k(o);
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 6;
endmodule
