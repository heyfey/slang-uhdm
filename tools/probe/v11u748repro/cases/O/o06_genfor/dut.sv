package cfg;
  typedef struct packed { logic [7:0] lo; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{lo: 8'd0, len: 8'd1};
  parameter seg_t [2:0] Segs = '{
    '{lo: 8'd5, len: 8'd2},
    '{lo: 8'd2, len: 8'd3},
    '{lo: 8'd0, len: 8'd2}
  };
endpackage
module leaf import cfg::*; #(parameter seg_t S = SegDef, parameter logic [15:0] D = '0) (output logic [15:0] q);
  assign q = D;
endmodule
module dut import cfg::*; (output logic [39:0] dq);
  localparam logic [39:0] Wide = 40'h12_3456_789A;
  for (genvar k = 1; k < 3; k++) begin : gk
    leaf #(.S(Segs[k]), .D(Wide[Segs[k].lo*4 +: Segs[k].len*4])) u (.q());
  end
  assign dq = '0;
endmodule
