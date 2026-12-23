module c #(parameter W = 2)(output [31:0] o);
  localparam S = W * 2;
  assign o = S;
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 8'd6;
endmodule
