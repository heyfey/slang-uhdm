package pk;
  parameter V = 5;
endpackage
module top(output logic [3:0] o);
  if (1) begin : g
    assign o = pk::V;
  end
endmodule
