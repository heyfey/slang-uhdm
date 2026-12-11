package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
endpackage
module ca(input logic [2:0] u, v, output logic [5:0] z);
  assign z = sp::f(u, v);
endmodule
module cb(input logic [2:0] s, t, output logic [5:0] z);
  assign z = sp::f(t, s);
endmodule
module dut(input logic [2:0] x, y, output logic [5:0] o, o2);
  cb b (.s(x), .t(y), .z(o2));
  ca a (.u(y), .v(x), .z(o));
endmodule
