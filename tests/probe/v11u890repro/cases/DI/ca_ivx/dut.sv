module top(input a, output b);
  integer iv = 1 + 1;
  assign #iv b = a;
endmodule
