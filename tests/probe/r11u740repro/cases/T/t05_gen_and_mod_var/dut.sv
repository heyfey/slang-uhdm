module dut (input logic [3:0] a, output logic [3:0] o, output logic [3:0] o2);
  typedef logic [3:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
    assign v = a;
  end
  box_t w;
  assign w = a;
  assign o = g[0].v;
  assign o2 = w;
endmodule
