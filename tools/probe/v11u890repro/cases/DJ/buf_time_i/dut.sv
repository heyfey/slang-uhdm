module top(input a, output b);
  time iv = 1;
  buf #iv g (b, a);
endmodule
