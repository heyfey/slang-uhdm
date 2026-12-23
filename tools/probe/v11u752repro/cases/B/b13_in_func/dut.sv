package pk; typedef logic [3:0] mubi_t; typedef enum logic [1:0] {EA, EB} en_t; typedef struct packed { logic [1:0] x; } in_t; endpackage
module top import pk::*; (output logic [3:0] o);
  function automatic logic [3:0] fn();
    typedef struct packed { mubi_t f; logic b; } s_t;
    s_t v;
    v = '0;
    return v.f;
  endfunction
  assign o = fn();
endmodule
