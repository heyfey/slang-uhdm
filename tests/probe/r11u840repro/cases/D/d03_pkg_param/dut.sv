package pk;
  localparam int W = 32;
endpackage
module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    always_comb a[i] = pk::W'(i);
  end
  assign o = a;
endmodule
