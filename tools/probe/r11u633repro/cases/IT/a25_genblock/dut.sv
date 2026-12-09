interface types;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } hdr_t;
endinterface
module child (types t, input logic [7:0] in1, output logic [2:0] y1);
  if (1) begin : g
    typedef t.hdr_t hdr_t;
    hdr_t m;
    assign m = in1;
    assign y1 = m.a;
  end
endmodule
module top (input logic [7:0] in1, output logic [2:0] y1);
  types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
