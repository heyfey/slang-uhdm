module top(input a, output y);
  parameter d = 3;
  assign #(0) y = a;
endmodule
