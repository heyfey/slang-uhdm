module top(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  always_comb o = $unsigned(A + b);
endmodule
