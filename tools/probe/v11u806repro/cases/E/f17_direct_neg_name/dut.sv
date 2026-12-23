module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module dut #(parameter P = 3)(output [31:0] o);
  c u(o);
  defparam u.W = -P;
endmodule
