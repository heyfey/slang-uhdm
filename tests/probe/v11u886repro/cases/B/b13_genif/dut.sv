module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  if (P == 1) begin : g
    foo u(.x(P), .y(y), .a(a));
  end
endmodule
