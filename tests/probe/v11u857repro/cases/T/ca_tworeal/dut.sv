module top(input a, output y);
  parameter d = 3;
  assign #(1.5,2) y = a;
endmodule
