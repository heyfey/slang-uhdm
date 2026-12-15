module dut (input logic [3:0] a, output logic [3:0] o);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } s_t;
  for (genvar i = 0; i < 2; i++) begin : g
    s_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
