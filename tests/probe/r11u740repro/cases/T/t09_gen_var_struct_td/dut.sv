module dut (input logic [3:0] a, output logic [3:0] o);
  typedef struct packed { logic [3:0] f; } box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
    assign v.f = a;
  end
  assign o = g[0].v.f;
endmodule
