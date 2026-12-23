package cfg;
  typedef struct packed { logic [7:0] lo; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{lo: 8'd0, len: 8'd1};
  parameter seg_t [2:0] Segs = '{
    '{lo: 8'd5, len: 8'd2},
    '{lo: 8'd2, len: 8'd3},
    '{lo: 8'd0, len: 8'd2}
  };
endpackage
module dut import cfg::*; (output logic [7:0] o);
  case (Segs[1].len)
    8'd3: begin : g3
      assign o = 8'd3;
    end
    default: begin : gd
      assign o = 8'd0;
    end
  endcase
endmodule
