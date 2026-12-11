typedef struct packed { logic [3:0] a; logic [3:0] b; } us_t;
typedef union packed { us_t s; logic [7:0] v; } uu_t;
module dut (input logic [7:0] i, output logic [7:0] o);
  uu_t x;
  assign x = uu_t'(i);
  assign o = x.s.a;
endmodule
