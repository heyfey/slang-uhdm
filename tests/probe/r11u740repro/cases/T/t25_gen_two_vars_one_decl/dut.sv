module dut #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] o);
  typedef logic [W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v, w;
    assign v = a;
    assign w = v;
  end
  assign o = g[1].w;
endmodule
