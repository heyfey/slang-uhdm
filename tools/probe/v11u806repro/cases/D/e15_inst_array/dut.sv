module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module dut(output [31:0] o0, o1);
  c u[1:0] ({o1, o0});
  defparam u[1].W = 6;
endmodule
