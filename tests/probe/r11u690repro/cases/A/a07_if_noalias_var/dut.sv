interface typ ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  f_t x;
endinterface
module top (input logic [5:0] d, output logic o);
  typ t0();
  assign t0.x = d;
  assign o = t0.x.k == 2'd1;
endmodule
