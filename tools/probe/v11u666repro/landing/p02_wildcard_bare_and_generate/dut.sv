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
  import pk::*;
  function automatic logic h(input logic v);
    return v;
  endfunction
  assign o[0] = h(PP[0]);
  for (genvar i = 1; i < 4; i++) begin : g
    assign o[i] = h(pk::PP[i]);
  end
  assign o[7:4] = '0;
endmodule
