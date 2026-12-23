module dut (input logic [15:0] i, output logic [15:0] o, p);
  typedef struct packed { logic [7:0] hi; logic [7:0] lo; } s_t;
  typedef union packed { s_t s; logic [15:0] v; } u_t;
  assign o = u_t'(i);
  assign p = s_t'(i);
endmodule
