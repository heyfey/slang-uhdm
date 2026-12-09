interface aa_types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
module child (aa_types t, input logic [7:0] in1, output logic [2:0] y1);
  mid u (.t(t), .in1(in1), .y1(y1));
endmodule
module top (input logic [7:0] in1, output logic [2:0] y1);
  aa_types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
module mid (aa_types t, input logic [7:0] in1, output logic [2:0] y1);
  typedef t.hdr_t hdr_t;
  hdr_t m;
  assign m = in1;
  assign y1 = m.a;
endmodule
