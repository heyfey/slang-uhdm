module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    typedef logic [W-1:0] box_t;
    box_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
