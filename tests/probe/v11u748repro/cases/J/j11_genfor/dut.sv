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
module dut import cfg::*; (input logic [39:0] di, output logic [39:0] dq);
  for (genvar k = 1; k < 3; k++) begin : gk
    leaf #(.S(Segs[k])) u (.q(dq[Segs[k].lo*4 +: Segs[k].len*4]));
  end
endmodule
