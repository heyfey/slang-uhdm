module top(input a, output b);
  byte iv = 1;
  buf #iv g (b, a);
endmodule
