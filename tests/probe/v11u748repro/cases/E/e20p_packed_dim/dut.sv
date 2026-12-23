package cfg;
  typedef enum logic [1:0] { Slow, Fast } spd_e;
  typedef struct packed { spd_e spd; logic [7:0] lo; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{spd: Slow, lo: 8'd0, len: 8'd1};
  parameter seg_t [2:0] Segs = '{
    '{spd: Fast, lo: 8'd5, len: 8'd2},
    '{spd: Slow, lo: 8'd2, len: 8'd3},
    '{spd: Fast, lo: 8'd0, len: 8'd2}
  };
endpackage
module leaf import cfg::*; #(parameter seg_t S = SegDef) (output logic [7:0] q);
  logic [S.len-1:0] a [1];
  assign a[0] = 8'd1;
  assign q = a[0];
endmodule
module dut import cfg::*; (output logic [7:0] q, output logic [7:0] r);
  leaf #(.S(Segs[1])) u (.q(q));
  assign r = 8'd0;
endmodule
