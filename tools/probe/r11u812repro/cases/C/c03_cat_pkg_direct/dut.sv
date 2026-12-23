package pk;
  localparam bit [1:0][2:0] C = {3'b111, 3'b011};
endpackage
module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = pk::C[1][i] + pk::C[0][i];
    assign o[i] = p;
  end
endmodule
