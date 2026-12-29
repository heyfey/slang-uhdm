module top(input a, output y);
  parameter d = 3;
  assign #(1e1) y = a;
endmodule
