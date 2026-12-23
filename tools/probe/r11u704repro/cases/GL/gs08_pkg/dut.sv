package pk;
  localparam logic [1:0][31:0] T = {32'd3, 32'd4};
endpackage
module top (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int unsigned X = pk::T[d];
    assign o[d*32 +: 32] = X;
  end
endmodule
