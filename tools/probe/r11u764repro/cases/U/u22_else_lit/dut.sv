module top(input logic [1:0] a, input logic b, output logic o);
  logic u;
  if (0) begin : ga
    assign u = b;
  end else begin : gb
    assign u = (|a) & b;
  end
  assign o = u;
endmodule
