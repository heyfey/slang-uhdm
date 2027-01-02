module top(input a, output b);
  bit [3:0] iv;
  buf #iv g (b, a);
endmodule
