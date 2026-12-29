module top(input a, output y);
  parameter d = 3;
  assign #(d) y = a;
endmodule
