module top(input logic b, output logic [7:0] o);
  localparam A = 8'hA0;
  assign o = $unsigned(A + b);
endmodule
