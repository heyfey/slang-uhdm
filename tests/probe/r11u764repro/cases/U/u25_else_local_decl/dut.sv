module top(input logic [1:0] a, input logic b, output logic o);
  logic u;
  if (0) begin : ga
    assign u = b;
  end else begin : gb
    logic w;
    assign w = (|a) & b;
    assign u = w;
  end
  assign o = u;
endmodule
