module top(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  localparam logic [7:0] B = 8'h0F;
  assign o = $unsigned(A + B + b);
endmodule
