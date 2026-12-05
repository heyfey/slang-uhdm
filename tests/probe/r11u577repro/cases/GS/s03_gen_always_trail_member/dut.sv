// s01 with the path ending in a member (no trailing bit select).
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [7:0] e1; logic [7:0] e0; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g1
    l_t l;
    always_comb begin l = '0; l.ops[1].e1 = a; end
    assign q = l.ops[1];
  end
endmodule
