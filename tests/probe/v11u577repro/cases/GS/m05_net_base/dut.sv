module dut(input logic [7:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  wire l_t l;
  assign l.ops[1].e[1] = a;
  assign q = l;
endmodule
