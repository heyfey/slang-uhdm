module top(input a, output b);
  real iv = 0.5;
  assign #iv b = a;
endmodule
