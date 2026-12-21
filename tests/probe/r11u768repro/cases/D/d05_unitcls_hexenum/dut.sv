package p;
  typedef enum logic [3:0] {A = 4'h3, B = 4'hA} h_t;
  typedef enum {U0 = 5, U1 = 7} u_t;
  function int g(h_t a, u_t b);
    return 0;
  endfunction
endpackage
class env;
  function int f();
    return p::g(p::B, p::U1);
  endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
