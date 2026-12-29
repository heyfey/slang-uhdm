module top(input a, output y);
  parameter d = 3;
  not #(1,2) n0 (y, a);
endmodule
