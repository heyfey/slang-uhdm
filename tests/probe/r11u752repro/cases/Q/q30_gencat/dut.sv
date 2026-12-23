package pk;
  parameter logic [7:0] V = {4'h1, 4'h2};
endpackage
module top(output logic [7:0] o);
  if (1) begin : g
    assign o = pk::V;
  end
endmodule
