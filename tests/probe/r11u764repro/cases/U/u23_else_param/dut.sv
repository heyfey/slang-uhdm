module top(input logic [1:0] a, input logic b, output logic o);
  localparam bit C = 1'b0;
  logic u;
  if (C) begin : ga
    assign u = b;
  end else begin : gb
    assign u = (|a) & b;
  end
  assign o = u;
endmodule
