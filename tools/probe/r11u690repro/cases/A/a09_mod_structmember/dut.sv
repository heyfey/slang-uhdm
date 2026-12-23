module top (input logic [5:0] d, output logic o);
  typedef struct packed { logic [1:0] a; } in_t;
  typedef struct packed { in_t k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
  assign x = d;
  assign o = x.k.a == 2'd1;
endmodule
