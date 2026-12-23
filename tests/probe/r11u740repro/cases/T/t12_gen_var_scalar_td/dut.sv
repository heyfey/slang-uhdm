module dut (input logic a, output logic o);
  typedef logic bit_t;
  for (genvar i = 0; i < 2; i++) begin : g
    bit_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
