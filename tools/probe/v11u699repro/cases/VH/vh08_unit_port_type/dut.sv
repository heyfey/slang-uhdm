typedef struct {
  struct { logic [3:0] a; logic c; } slot[2];
  logic v;
} pkt_t;
module sub (input pkt_t i, output logic [3:0] q);
  assign q = i.slot[1].a;
endmodule
module top (input logic [3:0] d, output logic [3:0] q);
  pkt_t w;
  assign w.slot[1].a = d;
  sub u (.i(w), .q(q));
endmodule
