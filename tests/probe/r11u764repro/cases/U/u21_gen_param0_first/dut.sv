module top(input logic [1:0] a, input logic b, output logic o);
  localparam int unsigned P = 0;
  logic u;
  if (1) begin : g
    assign u = (|P) & (|a) & b;
  end
  assign o = u;
endmodule
