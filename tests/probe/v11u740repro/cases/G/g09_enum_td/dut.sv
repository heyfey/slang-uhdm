module dut (input logic [1:0] a, output logic [1:0] o);
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  for (genvar i = 0; i < 2; i++) begin : g
    e_t v;
    assign v = e_t'(a);
  end
  assign o = g[0].v;
endmodule
