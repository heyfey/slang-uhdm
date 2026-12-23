// s01 in a generate-for scope, with a variable trailing index.
module dut(input logic [7:0] a, input logic k, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  for (genvar j = 0; j < 2; j++) begin : g
    l_t l;
    always_comb begin l = '0; l.ops[j].e[k] = a; end
    assign q[j*16 +: 16] = l.ops[1];
  end
endmodule
