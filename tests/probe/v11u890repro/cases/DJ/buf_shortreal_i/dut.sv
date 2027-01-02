module top(input a, output b);
  shortreal iv = 1.0;
  buf #iv g (b, a);
endmodule
