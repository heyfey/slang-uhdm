module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  localparam T = S;
  assign o = T;
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 8'd6;
endmodule
