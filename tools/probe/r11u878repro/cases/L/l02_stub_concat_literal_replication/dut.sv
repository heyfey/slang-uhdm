module top(input [1:0] a, output o);
  foo u1 (.d({a, {2{1'b0}}}), .q(o));
endmodule
