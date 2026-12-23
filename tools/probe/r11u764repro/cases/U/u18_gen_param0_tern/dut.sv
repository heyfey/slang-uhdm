module top(input logic [1:0] a, input logic b, output logic o);
  localparam bit Z = 1'b0;
  localparam int unsigned P = Z ? 2 : 0;
  logic u;
  if (1) begin : g
    assign u = (|a) & b & (|P);
  end
  assign o = u;
endmodule
