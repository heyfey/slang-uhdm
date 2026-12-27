module top(input logic b, output logic [7:0] o);
  localparam A = 'hA0;
  assign o = $unsigned(A + b);
endmodule
