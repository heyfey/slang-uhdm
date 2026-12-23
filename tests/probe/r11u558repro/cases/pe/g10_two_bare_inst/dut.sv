module sub(.X1(n), .X2(n));
  inout n;
endmodule
module top(inout wire p, q);
  sub u(.X1(p), .X2(q));
endmodule
