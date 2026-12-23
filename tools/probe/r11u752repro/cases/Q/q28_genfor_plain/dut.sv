package pk;
  parameter logic [3:0] V = 4'h5;
endpackage
module top(output logic [1:0][3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = pk::V;
  end
endmodule
