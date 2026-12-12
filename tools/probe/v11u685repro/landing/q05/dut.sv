interface typ #(parameter int W = 4) ();
  typedef struct packed { logic [1:0] k; logic [W-1:0] d; } hdr_t;
  typedef enum logic [1:0] { A, B, C } en_t;
  typedef logic [W+1:0] vec_t;
endinterface
module des (typ types, input logic [5:0] d, input logic [7:0] e, output logic [5:0] o);
  typedef types.hdr_t hdr_t;
  typedef types.en_t en_t;
  typedef types.vec_t vec_t;
  typedef struct packed { logic [2:0] x; logic [2:0] y; } loc_t;
  hdr_t h, h2;
  en_t en;
  vec_t vv;
  loc_t lc;
  function automatic logic f(input logic [5:0] a);
    hdr_t t;
    t = hdr_t'(a);
    return t.k[1];
  endfunction
  assign h = hdr_t'(d);
  always_comb h2 = hdr_t'(~d);
  assign en = en_t'(d[1:0]);
  assign vv = vec_t'(e);
  assign lc = loc_t'(d);
  if (1) begin : g
    hdr_t gh;
    assign gh = hdr_t'(d ^ 6'h3);
    assign o[5] = gh.k[0];
  end
  assign o[4:0] = {h.k[0], h2.k[1], en == types.B, vv[0], lc.x[0]} ^ {4'b0, f(d)};
endmodule
module top (input logic [5:0] d, input logic [7:0] e, output logic [5:0] o [3]);
  typ #(4) t0();
  typ #(4) t1();
  typ #(4) t2();
  des u0 (.types(t0), .d(d), .e(e), .o(o[0]));
  des u1 (.types(t1), .d(d), .e(e), .o(o[1]));
  des u2 (.types(t2), .d(d), .e(e), .o(o[2]));
endmodule
