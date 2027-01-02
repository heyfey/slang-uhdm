module top(input a, input [15:0] v, output y);
  parameter S = "ABC";
  localparam integer SR = S;
  bar #(.Q(SR)) u1(.x(40'd0), .y(y), .a(a));
endmodule
module bar #(parameter Q = 0) (input [40:1] x, output y, input a);
endmodule
