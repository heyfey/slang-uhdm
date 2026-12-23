package p;
  typedef logic [1:0] t;
endpackage
package q;
  p::t [1:0][3:0] qv;
  typedef p::t [1:0][3:0] u_t;
  function automatic p::t [1:0][1:0] f(input p::t [1:0][1:0] a);
    return a;
  endfunction
endpackage
class C;
  p::t [1:0][3:0] cv;
endclass
module ch(output logic o);
  typedef struct packed { p::t [1:0][1:0] m; logic k; } s_t;
  s_t s;
  p::t [1:0][3:0] x;
  q::u_t u;
  assign s = '0;
  assign x = '0;
  assign u = '0;
  assign o = ^s ^ ^x ^ ^u ^ ^q::f(8'h0);
endmodule
module top(output logic a, output logic b);
  ch u0(.o(a));
  ch u1(.o(b));
endmodule
