module top(input a, output b);
  shortreal iv;
  buf #iv g (b, a);
endmodule
