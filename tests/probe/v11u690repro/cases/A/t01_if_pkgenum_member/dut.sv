package p;
  typedef enum logic [1:0] {A, B, C} pt_e;
endpackage
interface ifc import p::*; ();
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
endinterface
module top (input logic [5:0] d, output logic o);
  ifc u();
  assign u.x = d;
  assign o = u.x.k == p::B;
endmodule
