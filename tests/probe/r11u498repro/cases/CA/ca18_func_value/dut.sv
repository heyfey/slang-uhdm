package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  function automatic s_t mk(int x);
    s_t r; r.a = 8'd1; r.n = x; return r;
  endfunction
  localparam s_t F = mk(21);
endpackage
module top(output logic [31:0] o);
  assign o = p::F.n;
endmodule
