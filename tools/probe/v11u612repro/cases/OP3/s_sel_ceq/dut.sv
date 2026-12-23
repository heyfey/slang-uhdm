module top(output int o);
  localparam logic [7:0] A = 8'h35, B = 8'h33;
  localparam int P = A[3:0] === B[3:0];
  assign o = P;
endmodule
