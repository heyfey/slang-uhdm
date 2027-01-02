module top(input a, output b, c);
  integer iv;
  assign #iv b = a, c = a;
endmodule
