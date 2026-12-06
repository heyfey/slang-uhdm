module top(output logic o);
  localparam int N = 2;
  localparam bit [1:-1][N-1:0] P = 6'b101010;
  assign o = P[0][0];
endmodule
