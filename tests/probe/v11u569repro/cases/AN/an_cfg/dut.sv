typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module dut #(parameter cfg_t K = '{w: 5, d: 2}) (output logic [31:0] o);
  typedef logic [K.w-1:0] t_t;
  typedef struct packed { struct packed { t_t a; } in; logic c; } s_t;
  s_t x;
  assign o = x;
endmodule
