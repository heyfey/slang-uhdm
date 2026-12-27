module top(input logic b, output logic [7:0] o);
  localparam [7:0] A = 8'hA0;
  always_comb o = A + b;
endmodule
