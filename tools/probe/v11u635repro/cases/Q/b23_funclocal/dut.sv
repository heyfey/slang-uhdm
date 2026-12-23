package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    typedef struct packed { p::t [3:0] m; } s_t;
    s_t s;
    s = x;
    return s;
  endfunction
  assign o = f(16'h1234);
endmodule
