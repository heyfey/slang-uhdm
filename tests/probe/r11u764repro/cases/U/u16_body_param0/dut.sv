module top(input logic [1:0] a, input logic b, output logic o);
  localparam int unsigned P = 0;
  logic u;
  assign u = (|a) & b & (|P);
  assign o = u;
endmodule
