module top(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  wire [7:0] t = $unsigned(A + b);
  assign o = t;
endmodule
