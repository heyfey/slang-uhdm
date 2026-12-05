// s01 at module scope.
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  l_t l;
  always_comb begin l = '0; l.ops[1].e[1] = a; end
  assign q = l.ops[1];
endmodule
