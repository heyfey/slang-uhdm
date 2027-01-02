module top(input a, output b);
  integer signed iv;
  buf #iv g (b, a);
endmodule
