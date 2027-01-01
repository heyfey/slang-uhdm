module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  sz u1 (.d({(P+1){1'b0}}), .q(o));
endmodule
