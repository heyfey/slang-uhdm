module top(input a, output y);
  parameter d = 3;
  assign #(d+1) y = a;
endmodule
