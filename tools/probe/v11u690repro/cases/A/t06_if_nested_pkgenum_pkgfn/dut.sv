package p;
  typedef enum logic [1:0] {A, B, C} pt_e;
  function automatic logic is_b(pt_e v);
    return v == B;
  endfunction
endpackage
interface ifc import p::*; ();
  typedef struct packed { pt_e k; logic e; } g_t;
  typedef struct packed { g_t m; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
endinterface
module top (input logic [6:0] d, output logic o);
  ifc u();
  assign u.x = d;
  assign o = p::is_b(u.x.m.k);
endmodule
