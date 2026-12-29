module top(input a, output y);
  parameter d = 3;
  assign #(1.5_0) y = a;
endmodule
