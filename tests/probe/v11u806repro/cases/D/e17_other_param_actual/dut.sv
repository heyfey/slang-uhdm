module c #(parameter W = 2, parameter V = 3)(output [31:0] o);
  localparam S = W;
  assign o = S + V;
endmodule
module dut(output [31:0] o);
  c #(.V(5)) u(o);
  defparam u.W = 6;
endmodule
