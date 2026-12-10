package p;
  typedef struct packed { logic [1:0] a; } se_t;
  typedef se_t [1:0] sarr_t;
  typedef struct packed { sarr_t m; } s_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
