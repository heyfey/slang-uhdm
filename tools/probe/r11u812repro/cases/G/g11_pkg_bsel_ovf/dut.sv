package pk;
  localparam bit [2:0] C = 3'b111;
endpackage
module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = pk::C[0] + pk::C[1];
    assign o[i] = p;
  end
endmodule
