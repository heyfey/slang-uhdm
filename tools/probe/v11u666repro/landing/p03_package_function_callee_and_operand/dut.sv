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
  assign o[0] = pk::g(pk::PP[2]);
  assign o[1] = h(pk::PP[3]) ^ 1'b1;
  assign o[2] = h(~pk::PP[4]);
  assign o[7:3] = '0;
endmodule
