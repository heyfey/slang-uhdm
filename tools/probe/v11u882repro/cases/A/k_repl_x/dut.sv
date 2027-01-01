module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  sz u1 (.d({2{1'bx}}), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
