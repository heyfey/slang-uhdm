module top(input a, output b);
  reg [3:0] iv = 2;
  assign #iv b = a;
endmodule
