interface types #(parameter int W = 4);
  typedef struct packed { logic [W-1:0] a; logic b; } hdr_t;
endinterface
module child (types t, input logic [7:0] in1, output logic y1);
  typedef t.hdr_t hdr_t;
  hdr_t m;
  assign m = in1;
  assign y1 = m.b;
endmodule
module top (input logic [7:0] in1, output logic y1);
  types #(6) t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
