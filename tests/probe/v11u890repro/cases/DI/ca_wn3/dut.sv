module top(input a, output b);
  wire [3:0] iv = 3;
  assign #iv b = a;
endmodule
