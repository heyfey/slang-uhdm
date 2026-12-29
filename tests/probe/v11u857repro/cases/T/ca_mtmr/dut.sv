module top(input a, output y);
  parameter d = 3;
  assign #(0.5:1.5:2.5) y = a;
endmodule
