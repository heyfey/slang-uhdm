package pk;
  parameter int N = 4;
endpackage
module top import pk::*; (input logic [1:0] i, output logic [3:0] o);
  if (N == 1) begin : one
    assign o = 1'b1;
  end else begin : many
    assign o = (N)'(1'b1 << i);
  end
endmodule
