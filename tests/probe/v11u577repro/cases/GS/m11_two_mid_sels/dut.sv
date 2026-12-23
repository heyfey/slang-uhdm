module dut(input logic [3:0] a, output logic [63:0] q);
  typedef struct packed { logic [1:0][3:0] c; } b_t;
  typedef struct packed { b_t [1:0] b; } a_t;
  typedef struct packed { a_t [1:0] a; } l_t;
  l_t l;
  assign l.a[1].b[0].c[1] = a;
  assign q = l;
endmodule
