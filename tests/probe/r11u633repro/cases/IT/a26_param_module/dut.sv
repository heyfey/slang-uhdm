interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
module child #(parameter int P = 1) (types t, input logic [7:0] in1, output logic [2:0] y1);
  typedef t.hdr_t hdr_t;
  hdr_t m;
  assign m = in1;
  assign y1 = m.a + 3'(P);
endmodule
module top (input logic [7:0] in1, output logic [2:0] y1, output logic [2:0] y2);
  types t();
  child #(1) c (.t(t), .in1(in1), .y1(y1));
  child #(2) d (.t(t), .in1(in1), .y1(y2));
endmodule
