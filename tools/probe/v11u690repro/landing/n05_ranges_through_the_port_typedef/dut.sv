interface typ #(parameter int W = 4, parameter int V = 2) ();
  localparam int LW = W + 1;
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { logic [V-1:0] s; } in_t;
  typedef struct packed {
    pt_e k;
    logic [W-1:0] d;
    logic [W:1] e;
    logic [W+V-1:0] wv;
    logic [LW-1:0] l;
    logic [1:0][W-1:0] two;
    in_t n;
  } hdr_fields;
  typedef hdr_fields hdr_t;
endinterface
module des (typ types, input logic [63:0] d, output logic [2:0] o);
  typedef types.hdr_t hdr_t;
  hdr_t h;
  assign h = d[$bits(hdr_t)-1:0];
  assign o = {h.k == 2'd1, h.d[0], h.n.s[0]};
endmodule
module top (input logic [63:0] d, output logic [2:0] o0, o1, o2);
  typ #(4) t0();
  typ #(.W(6), .V(3)) t1();
  des u0 (.types(t0), .d(d), .o(o0));
  des u1 (.types(t1), .d(d), .o(o1));
  des u2 (.types(t0), .d(~d), .o(o2));
endmodule
