module top(input logic b, output logic [7:0] o);
  localparam int A = 160;
  assign o = $unsigned(A + b);
endmodule
