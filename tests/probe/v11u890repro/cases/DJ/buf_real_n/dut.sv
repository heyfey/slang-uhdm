module top(input a, output b);
  real iv;
  buf #iv g (b, a);
endmodule
