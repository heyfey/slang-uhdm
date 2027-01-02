module top(input a, output b);
  integer signed iv = 1;
  buf #iv g (b, a);
endmodule
