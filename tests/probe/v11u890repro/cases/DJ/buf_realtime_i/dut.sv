module top(input a, output b);
  realtime iv = 1.0;
  buf #iv g (b, a);
endmodule
