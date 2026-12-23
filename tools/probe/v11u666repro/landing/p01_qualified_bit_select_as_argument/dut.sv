package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q);
    s_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  parameter logic [7:0] PP = 8'hA5;
  function automatic logic g(input logic v);
    return ~v;
  endfunction
endpackage
module top(output logic [7:0] o);
  function automatic logic h(input logic v);
    return v;
  endfunction
  assign o[0] = h(pk::PP[0]);
  assign o[1] = h(pk::PP[7]);
  assign o[7:2] = '0;
endmodule
