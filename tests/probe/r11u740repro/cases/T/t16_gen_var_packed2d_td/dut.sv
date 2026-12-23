module dut (input logic [7:0] a, output logic [7:0] o);
  typedef logic [1:0][3:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
