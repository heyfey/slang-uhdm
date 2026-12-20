package pk;
  parameter int I = 1;
endpackage
module top(input logic [3:0] a, output logic o);
  if (1) begin : g
    assign o = a[pk::I];
  end
endmodule
