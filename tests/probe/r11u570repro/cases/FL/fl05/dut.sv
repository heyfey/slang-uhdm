// unsized literal element, two members, names differ
package p;
  typedef struct packed { int A; int Bz; } u_t;
  typedef struct packed { int X; int Y; } c_t;
  function automatic c_t mk(u_t c);
    c_t r;
    r.X = c.Bz;
    r.Y = c.A;
    return r;
  endfunction
  localparam u_t B = '{A: 8, Bz: 16};
endpackage
module top #(parameter p::c_t C = p::mk(p::B)) (output logic [C.X-1:0] o);
  assign o = '0;
endmodule
