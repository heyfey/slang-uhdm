module top(input logic [1:0] a, input logic b, output logic o);
  logic u;
  if (1) begin : g
    localparam int unsigned P = 2;
    assign u = b & (|P);
  end
  assign o = u;
endmodule
