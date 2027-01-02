module top(input a, input [15:0] v, output y);
  parameter S = "ABC";
  localparam bit [7:0] SR = S;
  foo u1(.x({SR, 8'h0}), .y(y), .a(a));
endmodule
