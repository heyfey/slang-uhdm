module top(input a, output y);
  parameter d = 3;
  assign #(5) y = a;
endmodule
