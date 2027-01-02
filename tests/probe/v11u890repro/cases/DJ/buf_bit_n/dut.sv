module top(input a, output b);
  bit iv;
  buf #iv g (b, a);
endmodule
