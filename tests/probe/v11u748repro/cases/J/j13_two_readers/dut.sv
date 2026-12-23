package cfg;
  typedef struct packed { logic [7:0] lo; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{lo: 8'd0, len: 8'd1};
  parameter seg_t [2:0] Segs = '{
    '{lo: 8'd5, len: 8'd2},
    '{lo: 8'd2, len: 8'd3},
    '{lo: 8'd0, len: 8'd2}
  };
endpackage
module leaf import cfg::*; #(parameter seg_t S = SegDef) (output logic [S.len*4-1:0] q);
  assign q = '1;
endmodule
module rd1 import cfg::*; (output logic [39:0] dq);
  leaf #(.S(Segs[1])) u (.q(dq[Segs[1].lo*4 +: Segs[1].len*4]));
endmodule
module rd2 import cfg::*; (output logic [39:0] dq);
  leaf #(.S(Segs[2])) u (.q(dq[Segs[2].lo*4 +: Segs[2].len*4]));
endmodule
module dut (output logic [39:0] a, output logic [39:0] b);
  rd1 r1 (.dq(a));
  rd2 r2 (.dq(b));
endmodule
