module child;
  localparam int A = 10;
  parameter int B = 1;
  localparam int C = B * 2;
endmodule
module top;
  child #(7) u();
endmodule
