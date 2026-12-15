module dut #(parameter int W = 4) (input logic [2*W-1:0] a, output logic [2*W-1:0] o);
  typedef logic [1:0][W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
