interface typ #(parameter int W = 4) ();
  typedef struct packed { logic [1:0] k; logic [W-1:0] d; } hdr_t;
  typedef enum logic [1:0] { A, B, C } en_t;
  typedef logic [W+1:0] vec_t;
endinterface
module des (typ types, input logic [5:0] d, input logic [7:0] e, output logic o);
  typedef types.hdr_t hdr_t;
  function automatic logic f(input logic [5:0] a);
    hdr_t t;
    t = hdr_t'(a);
    return t.k[1];
  endfunction
  assign o = f(d);
endmodule
module top (input logic [5:0] d, input logic [7:0] e, output logic [2:0] o);
  typ #(4) t0();
  typ #(4) t1();
  typ #(4) t2();
  des u0 (.types(t0), .d(d), .e(e), .o(o[0]));
  des u1 (.types(t1), .d(d), .e(e), .o(o[1]));
  des u2 (.types(t2), .d(d), .e(e), .o(o[2]));
endmodule
