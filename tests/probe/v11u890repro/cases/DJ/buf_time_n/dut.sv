module top(input a, output b);
  time iv;
  buf #iv g (b, a);
endmodule
