package cfg;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  typedef struct packed { in_t inr; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{inr: '{a: 4'd0, b: 4'd0}, len: 8'd1};
  parameter seg_t [1:0] Segs = '{
    '{inr: '{a: 4'd1, b: 4'd2}, len: 8'd2},
    '{inr: '{a: 4'd3, b: 4'd4}, len: 8'd3}
  };
endpackage
module leaf import cfg::*; #(parameter seg_t S = SegDef) (output logic [7:0] q);
  assign q = 8'(S.inr.a);
endmodule
module dut import cfg::*; (output logic [7:0] q, output logic [7:0] r);
  leaf #(.S(Segs[1])) u (.q(q));
  assign r = 8'd0;
endmodule
