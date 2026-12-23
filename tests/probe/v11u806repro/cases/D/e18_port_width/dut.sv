module c #(parameter W = 2)(output [W-1:0] o);
  localparam S = W;
  assign o = S;
endmodule
module dut(output [7:0] o);
  c u(o);
  defparam u.W = 6;
endmodule
