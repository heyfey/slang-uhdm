module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  assign #iv b = a;
endmodule
