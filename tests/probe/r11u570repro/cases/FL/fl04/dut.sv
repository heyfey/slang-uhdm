// source member of a different type than the destination member
package p;
  typedef struct packed { logic [15:0] W; } u_t;
  typedef struct packed { int unsigned W; } c_t;
  function automatic c_t mk(u_t c);
    c_t r;
    r.W = c.W;
    return r;
  endfunction
  localparam u_t B = '{W: 16'd64};
endpackage
module top #(parameter p::c_t C = p::mk(p::B)) (output logic [C.W-1:0] o);
  assign o = '0;
endmodule
