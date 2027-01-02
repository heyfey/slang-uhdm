module top(input a, output b);
  longint iv = 1;
  buf #iv g (b, a);
endmodule
