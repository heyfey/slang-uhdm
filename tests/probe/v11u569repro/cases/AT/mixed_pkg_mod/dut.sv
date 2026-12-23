package p;
  typedef logic [3:0] pt_t;
endpackage
module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { p::pt_t q; t_t a; } s_t;
  s_t x;
  assign o = x;
endmodule
