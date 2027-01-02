module top(input a, output b);
  logic iv;
  buf #iv g (b, a);
endmodule
