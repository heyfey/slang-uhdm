module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  logic [S-1:0] v;
  assign v = '1;
  assign o = v;
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 6;
endmodule
