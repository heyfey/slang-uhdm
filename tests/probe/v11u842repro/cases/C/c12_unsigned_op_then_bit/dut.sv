module top(input logic b, input logic [3:0] n, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  assign o = $unsigned(A + b) + n[0];
endmodule
