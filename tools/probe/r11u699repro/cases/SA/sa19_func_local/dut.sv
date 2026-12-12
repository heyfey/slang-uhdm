module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
  function automatic logic [3:0] f(logic [3:0] a);
    t_t v;
    v.m[1].x = a;
    return v.m[1].x;
  endfunction
  assign q = f(d);
endmodule
