module top(input logic [7:0] a, output logic [7:0] y, output logic [7:0] z);
  always_comb begin : blk
    typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
    typedef union packed { pair_t p; logic [7:0] raw; } u_t;
    typedef enum logic [1:0] { E0, E1 } e_t;
    pair_t v;
    u_t u;
    e_t e;
    v = a;
    u.raw = a;
    e = E1;
    y = {v.lo, u.p.hi} ^ {6'b0, e};
  end
  function automatic logic [7:0] f(input logic [7:0] x);
    typedef struct packed { logic [7:0] b; } w_t;
    w_t w;
    w.b = x;
    return w.b;
  endfunction
  assign z = f(a);
endmodule
