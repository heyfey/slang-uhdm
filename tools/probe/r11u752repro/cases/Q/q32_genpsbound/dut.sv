package pk;
  parameter int W = 3;
endpackage
module top(input logic [7:0] a, output logic [3:0] o);
  if (1) begin : g
    assign o = a[pk::W:0];
  end
endmodule
