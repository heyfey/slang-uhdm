package p;
  typedef enum logic [1:0] {A, B, C} pt_e;
  function automatic logic is_b(pt_e v);
    return v == B;
  endfunction
endpackage
interface ifc import p::*; ();
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
endinterface
interface jfc import p::*; ();
  logic y;
  function automatic logic is_c(pt_e v);
    return v == C;
  endfunction
endinterface
module top (input logic [5:0] d, output logic o, output logic o2);
  ifc u();
  jfc w();
  assign u.x = d;
  assign o = p::is_b(u.x.k);
  assign o2 = w.is_c(u.x.k);
endmodule
