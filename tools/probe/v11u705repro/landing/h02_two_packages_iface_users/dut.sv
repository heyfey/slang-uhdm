package a;
  parameter int N = 2;
  typedef struct packed { logic x; logic y; } s_t;
endpackage
package b;
  import a::*;
  parameter int K = 3;
  typedef struct packed { logic [1:0] f; } t_t;
  function automatic s_t [N-1:0] fa(logic [3:0] v);
    s_t [N-1:0] la;
    t_t [K-1:0] lk;
    s_t [a::N-1:0] lq;
    t_t [b::K-1:0] lb;
    la = v;
    lk = {v, v[1:0]};
    lq = la;
    lb = lk;
    return la ^ lq ^ s_t'(lb[0]);
  endfunction
  function automatic t_t [K-1:0] fb(logic [5:0] v);
    return v;
  endfunction
endpackage
interface bus (input logic clk);
  import b::*;
  logic [3:0] d;
  logic [3:0] q;
  function automatic logic [3:0] conv(logic [3:0] v);
    t_t [K-1:0] li;
    li = fb({v, v[1:0]});
    return fa(v) ^ 4'(li);
  endfunction
  assign q = conv(d);
  modport m (input d, output q);
endinterface
module user (bus.m p, output logic [3:0] o);
  function automatic logic [5:0] loc(logic [5:0] v);
    b::t_t [b::K-1:0] lm;
    lm = b::fb(v);
    return lm;
  endfunction
  logic [5:0] lr;
  assign lr = loc({p.d, 2'b0});
  assign o = p.q ^ lr[3:0];
endmodule
module top (input logic clk, input logic [3:0] d, output logic [3:0] o0, output logic [3:0] o1);
  bus i0 (.clk(clk));
  bus i1 (.clk(clk));
  assign i0.d = d;
  assign i1.d = ~d;
  user u0 (.p(i0.m), .o(o0));
  user u1 (.p(i1), .o(o1));
endmodule
