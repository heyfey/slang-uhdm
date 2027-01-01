module top(input [7:0] v, output o);
  foo u1 (.d(v[4-1]), .q(o));
endmodule
