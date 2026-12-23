interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
module c1 (types t, input logic [7:0] in1, output logic [2:0] y1);
  typedef t.hdr_t h1_t;
  h1_t m;
  assign m = in1;
  assign y1 = m.a;
endmodule
module c2 (types t, input logic [7:0] in1, output logic [4:0] y1);
  typedef t.hdr_t h2_t;
  h2_t m;
  assign m = in1;
  assign y1 = m.b;
endmodule
module top (input logic [7:0] in1, output logic [2:0] y1, output logic [4:0] y2);
  types t();
  c1 u1 (.t(t), .in1(in1), .y1(y1));
  c2 u2 (.t(t), .in1(in1), .y1(y2));
endmodule
