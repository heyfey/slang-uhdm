module top(output [63:0] o1, output [63:0] o2, output real o3);
  parameter real P = 4.0;
  assign o1 = P / 2;
  assign o2 = P + 0.5;
  assign o3 = P * 3;
endmodule
