package cfg;
  typedef struct packed { logic [7:0] lo; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{lo: 8'd0, len: 8'd1};
  parameter seg_t [2:0] Segs = '{
    '{lo: 8'd5, len: 8'd2},
    '{lo: 8'd2, len: 8'd3},
    '{lo: 8'd0, len: 8'd2}
  };
endpackage
module dut import cfg::*; (input logic [2:0] a, output logic [15:0] w);
  always_comb begin
    w = '0;
    w[4 +: Segs[1].len] = a;
  end
endmodule
