interface typ #(parameter int W = 4) ();
  typedef struct packed { logic [1:0] k; logic [W-1:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
endinterface
module top (input logic [5:0] d, output logic o);
  typ t0();
  assign t0.x = d;
  assign o = t0.x.k == 2'd1;
endmodule
