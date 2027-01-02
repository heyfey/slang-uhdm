module top(input a, output b);
  logic [3:0] iv;
  buf #iv g (b, a);
endmodule
