module top(input a, output b);
  logic [3:0] iv = 4'd1;
  assign #iv b = a;
endmodule
