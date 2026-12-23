package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  parameter logic [6:0] PP = 7'd5;
endpackage
module child(input logic [6:0] d, output logic o);
  parameter logic [6:0] PD = 7'd5;
  import pk::*;
  function automatic logic [6:0] f(input logic [6:0] x);
    return x ^ 7'h1;
  endfunction
  typedef struct packed { logic [$bits(pk::alias_t)-1:0] f; } s_t;
  s_t m;
  assign o = m.f[1];
endmodule
module top(input logic [6:0] d, output logic [1:0] o);
  child u0(.d(d), .o(o[0]));
  child u1(.d(d), .o(o[1]));
endmodule
