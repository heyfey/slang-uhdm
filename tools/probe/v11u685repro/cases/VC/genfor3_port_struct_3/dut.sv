interface typ #(parameter int W = 4) ();
  typedef struct packed { logic [1:0] k; logic [W-1:0] d; } hdr_t;
  typedef enum logic [1:0] { A, B, C } en_t;
  typedef logic [W+1:0] vec_t;
endinterface
module des (typ types, input logic [5:0] d, input logic [7:0] e, output logic o);
  typedef types.hdr_t hdr_t;
  logic [2:0] oo;
  for (genvar i = 0; i < 3; ++i) begin : g
    hdr_t gh;
    assign gh = hdr_t'(d ^ 6'(i));
    assign oo[i] = gh.k[0];
  end
  assign o = ^oo;
endmodule
module top (input logic [5:0] d, input logic [7:0] e, output logic [2:0] o);
  typ #(4) t0();
  typ #(4) t1();
  typ #(4) t2();
  des u0 (.types(t0), .d(d), .e(e), .o(o[0]));
  des u1 (.types(t1), .d(d), .e(e), .o(o[1]));
  des u2 (.types(t2), .d(d), .e(e), .o(o[2]));
endmodule
