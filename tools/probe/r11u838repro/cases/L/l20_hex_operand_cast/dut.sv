module top(input logic b, output logic [2:0] o);
  localparam [7:0] A = 8'hA0;
  assign o = $unsigned(A + b);
endmodule
