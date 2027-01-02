module top(input a, output b);
  reg iv = 1'b1;
  buf #iv g (b, a);
endmodule
