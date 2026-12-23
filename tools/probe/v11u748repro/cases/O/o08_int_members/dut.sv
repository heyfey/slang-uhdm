package cfg;
  typedef struct packed { int lo; int len; } seg_t;
  parameter seg_t SegDef = '{lo: 0, len: 1};
  parameter seg_t [2:0] Segs = '{
    '{lo: 5, len: 2},
    '{lo: 2, len: 3},
    '{lo: 0, len: 2}
  };
endpackage
module leaf import cfg::*; #(parameter seg_t S = SegDef, parameter logic [15:0] D = '0) (output logic [15:0] q);
  assign q = D;
endmodule
module dut import cfg::*; (output logic [39:0] dq);
  localparam logic [39:0] Wide = 40'h12_3456_789A;
  leaf #(.S(Segs[1]), .D(Wide[Segs[1].lo*4 +: Segs[1].len*4])) u (.q(dq[15:0]));
endmodule
