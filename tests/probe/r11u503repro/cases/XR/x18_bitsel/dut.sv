module top(input logic [15:0] a, output logic o);
  localparam int K = 6;
  assign o = a[K ^ 3];
endmodule
