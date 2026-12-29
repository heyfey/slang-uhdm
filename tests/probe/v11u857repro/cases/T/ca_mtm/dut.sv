module top(input a, output y);
  parameter d = 3;
  assign #(1:2:3) y = a;
endmodule
