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
  logic [S.len-1:0] w;
  assign w = '1;
  assign q = 8'(w);
endmodule
module dut import cfg::*; (output logic [7:0] q, output logic [7:0] r);
  for (genvar k = 0; k < 3; k++) begin : gk
    leaf #(.S(Segs[k])) u (.q());
  end
  assign q = 8'd0;
  assign r = 8'd0;
endmodule
