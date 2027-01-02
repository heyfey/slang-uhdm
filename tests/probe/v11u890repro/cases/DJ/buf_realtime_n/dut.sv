module top(input a, output b);
  realtime iv;
  buf #iv g (b, a);
endmodule
