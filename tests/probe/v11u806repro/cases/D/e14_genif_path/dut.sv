module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module dut(output [31:0] o);
  if (1) begin : g
    c u(o);
  end
  defparam g.u.W = 6;
endmodule
