module top(input a, output b);
  real iv = 1.0;
  buf #iv g (b, a);
endmodule
