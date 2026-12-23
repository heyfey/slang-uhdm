module child (input logic [7:0] in1, output logic [2:0] y1);
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
  hdr_t m;
  assign m = hdr_t'(in1);
  assign y1 = m.a;
endmodule
module top (input logic [7:0] in1, output logic [2:0] y1);
  child c (.in1(in1), .y1(y1));
endmodule
