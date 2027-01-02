module top(input a, output b);
  reg iv;
  buf #iv g (b, a);
endmodule
