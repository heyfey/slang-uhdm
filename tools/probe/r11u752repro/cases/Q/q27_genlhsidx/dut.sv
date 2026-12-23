package pk;
  parameter int I = 1;
endpackage
module top(input logic a, output logic [3:0] o);
  if (1) begin : g
    assign o[pk::I] = a;
  end
endmodule
