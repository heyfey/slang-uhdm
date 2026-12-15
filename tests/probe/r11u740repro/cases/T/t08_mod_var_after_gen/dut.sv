module dut (input logic [3:0] a, output logic [3:0] o);
  typedef logic [3:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] v;
    assign v = a;
  end
  box_t w;
  assign w = a;
  assign o = w ^ g[0].v;
endmodule
