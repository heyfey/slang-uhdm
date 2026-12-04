// the parameter's caller actual is a module localparam
package p;
  typedef struct packed { int unsigned W; } u_t;
  typedef struct packed { int unsigned W; } c_t;
  function automatic c_t mk(u_t c);
    c_t r;
    r.W = c.W;
    return r;
  endfunction
endpackage
module top (output logic [7:0] o);
  localparam p::u_t B = '{W: 32'd64};
  localparam p::c_t C = p::mk(B);
  assign o = C.W[7:0];
endmodule
