package p;
  typedef struct packed { int unsigned W; int unsigned X; } c_t;
  function automatic c_t mk(int unsigned w);
    c_t r;
    r.W = w;
    r.X = (w == 32) ? '1 : '0;
    return r;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam p::c_t C = p::mk(32);
  localparam int unsigned XV = C.X;
  assign o = XV;
endmodule
