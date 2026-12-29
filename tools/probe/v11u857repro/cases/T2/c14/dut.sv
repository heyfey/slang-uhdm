module top(input a, output y);
  parameter d = 3;
  assign #(d, 2) y = a;
endmodule
