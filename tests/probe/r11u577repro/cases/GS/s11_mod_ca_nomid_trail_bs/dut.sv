// s10 with no select before the trailing one.
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t o; } l_t;
  l_t l;
  assign l.o.e[1] = a;
  assign l.o.e[0] = a;
  assign q = l.o;
endmodule
