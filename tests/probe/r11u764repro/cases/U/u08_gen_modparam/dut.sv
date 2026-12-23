module top #(parameter int unsigned P = 2) (input logic [1:0] a, input logic b, output logic o);
  logic u;
  if (1) begin : g
    assign u = (|a) & b & (|P);
  end
  assign o = u;
endmodule
