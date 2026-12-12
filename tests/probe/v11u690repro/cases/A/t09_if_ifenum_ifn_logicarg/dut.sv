interface ifc ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  function automatic logic is_b(logic [1:0] v);
    return v == B;
  endfunction
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
endinterface
module top (input logic [5:0] d, output logic o);
  ifc u();
  assign u.x = d;
  assign o = u.is_b(u.x.k);
endmodule
