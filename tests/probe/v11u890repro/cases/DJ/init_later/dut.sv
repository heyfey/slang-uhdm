module top(input a, output b);
  integer iv;
  initial iv = 1;
  buf #iv g (b, a);
endmodule
