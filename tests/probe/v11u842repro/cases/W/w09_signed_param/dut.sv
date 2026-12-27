module top(input logic b, output logic [7:0] o);
  localparam logic signed [7:0] A = -8'sd3;
  assign o = $unsigned(A + b);
endmodule
