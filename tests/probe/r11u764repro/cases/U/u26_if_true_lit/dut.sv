module top(input logic [1:0] a, input logic b, output logic o);
  logic u;
  if (1) begin : ga
    assign u = (|a) & b;
  end else begin : gb
    assign u = b;
  end
  assign o = u;
endmodule
