package pk;
  parameter W = 3;
endpackage
module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  sz u1 (.d(v[pk::W:0]), .q(o));
endmodule
