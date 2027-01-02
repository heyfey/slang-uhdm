module top(input a, output b);
  byte iv;
  buf #iv g (b, a);
endmodule
