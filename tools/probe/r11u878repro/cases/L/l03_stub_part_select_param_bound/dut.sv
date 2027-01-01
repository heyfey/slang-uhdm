module top #(parameter P = 1) (input [7:0] v, output o);
  foo u1 (.d(v[P:0]), .q(o));
endmodule
