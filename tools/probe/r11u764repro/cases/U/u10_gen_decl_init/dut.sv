module top(input logic [1:0] a, input logic b, output logic o);
  localparam int unsigned P = 2;
  logic u;
  if (1) begin : g
    logic v = b & (|P);
    assign u = v;
  end
  assign o = u;
endmodule
