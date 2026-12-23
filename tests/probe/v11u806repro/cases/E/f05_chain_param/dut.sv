module c #(parameter W = 2)(output [31:0] o);
  parameter S = W;
  parameter T = S;
  assign o = T;
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 6;
endmodule
