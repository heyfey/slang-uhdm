module top #(parameter bit C = 1'b0) (input logic [1:0] a, input logic b, output logic o);
  logic u;
  if (C) begin : ga
    assign u = b;
  end else begin : gb
    assign u = (|a) & b;
  end
  assign o = u;
endmodule
