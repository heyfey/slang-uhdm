module top(input a, output b);
  shortint iv = 1;
  buf #iv g (b, a);
endmodule
