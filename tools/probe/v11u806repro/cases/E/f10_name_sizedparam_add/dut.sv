module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module dut(output [31:0] o);
  localparam Q = 8'd3;
  localparam Z = Q + 1;
  c u(o);
  defparam u.W = Z;
endmodule
