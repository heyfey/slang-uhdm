module dut (input logic [7:0] a, output logic [7:0] o);
  typedef logic [3:0] nib_t;
  typedef nib_t [1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
