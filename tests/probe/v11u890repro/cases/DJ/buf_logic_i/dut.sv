module top(input a, output b);
  logic iv = 1'b1;
  buf #iv g (b, a);
endmodule
