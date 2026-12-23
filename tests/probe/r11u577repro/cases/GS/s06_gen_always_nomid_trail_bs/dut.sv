// s01 with no select before the trailing one (`l.o.e[1]`).
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t o; } l_t;
  if (1) begin : g1
    l_t l;
    always_comb begin l = '0; l.o.e[1] = a; end
    assign q = l.o;
  end
endmodule
