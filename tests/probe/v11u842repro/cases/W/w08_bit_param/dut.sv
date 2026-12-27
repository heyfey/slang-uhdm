module top(input logic b, output logic [7:0] o);
  localparam bit [7:0] A = 8'hA0;
  assign o = $unsigned(A + b);
endmodule
