module top(output o);
  real r = 1.0;
  foo u1 (.d(r), .q(o));
endmodule
