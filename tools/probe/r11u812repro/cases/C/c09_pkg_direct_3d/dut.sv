package pk;
  localparam bit [1:0][2:0][2:0] T = { {3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000} };
endpackage
module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = pk::T[1][i][0] + pk::T[1][i][1];
    assign o[i] = p;
  end
endmodule
