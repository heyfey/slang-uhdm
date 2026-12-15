module dut (input logic [3:0] a, output logic [3:0] o);
  typedef logic [3:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      box_t v;
      assign v = a;
    end
  end
  assign o = g[0].h[1].v;
endmodule
