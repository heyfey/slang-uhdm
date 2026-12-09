interface aa_types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
  typedef struct packed { logic [3:0] c; logic [3:0] d; } tl_t;
endinterface
module child (aa_types t, input logic [7:0] in1, output logic [2:0] y1);
  typedef t.hdr_t hdr_t;
  typedef t.tl_t tl_t;
  hdr_t m;
  tl_t n;
  assign m = in1;
  assign n = in1;
  assign y1 = m.a ^ n.c[2:0];
endmodule
module top (input logic [7:0] in1, output logic [2:0] y1);
  aa_types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
