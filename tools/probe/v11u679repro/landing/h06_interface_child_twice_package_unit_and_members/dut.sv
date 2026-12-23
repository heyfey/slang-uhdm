typedef logic [2:0] un_t;
typedef un_t [1:0] ua_t;
package pk;
  typedef logic [1:0] pn_t;
  typedef pn_t [1:0] pa_t;
  typedef pa_t [1:0] pb_t;
endpackage
interface ifc #(parameter type T = logic);
  typedef T [1:0] it_t;
  typedef it_t [1:0] it2_t;
  it_t v;
  it2_t v2;
endinterface
module ch #(parameter type T = logic [1:0])(input T [1:0] i, output logic [7:0] o);
  typedef T [1:0] ct_t;
  typedef ct_t [1:0] ct2_t;
  typedef struct packed { ct_t m; } st_t;
  ct_t a;
  ct2_t b;
  st_t s;
  function automatic ct_t f(input ct_t x);
    ct_t loc;
    loc = x;
    return loc;
  endfunction
  always_comb begin
    a = f(i);
    b = {a, a};
    s.m = a;
  end
  assign o = 8'(b) ^ 8'(s);
endmodule
module top(input logic [3:0] i, output logic [7:0] o0, output logic [7:0] o1, output logic [5:0] o2);
  import pk::*;
  ua_t u;
  pa_t p;
  pb_t q;
  pk::pa_t r;
  ifc f0();
  ifc #(.T(logic [1:0])) f1();
  ch c0(.i(i), .o(o0));
  ch #(.T(logic)) c1(.i(i[1:0]), .o(o1));
  always_comb begin
    u = i; p = i; q = {p, p}; r = p;
  end
  assign o2 = u ^ 6'(q) ^ 6'(r);
endmodule
