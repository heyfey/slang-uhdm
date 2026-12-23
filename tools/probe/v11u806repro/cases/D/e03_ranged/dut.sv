module c #(parameter W = 2)(output [31:0] o);
  localparam [7:0] S = W;
  assign o = S;
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 6;
endmodule
