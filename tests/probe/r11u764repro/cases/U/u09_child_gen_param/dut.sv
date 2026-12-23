module c(input logic [1:0] a, input logic b, output logic o);
  localparam int unsigned P = 2;
  logic u;
  if (1) begin : g
    assign u = (|a) & b & (|P);
  end
  assign o = u;
endmodule
module top(input logic [1:0] a, input logic b, output logic o);
  c u(.a, .b, .o);
endmodule
