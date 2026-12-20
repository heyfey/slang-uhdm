package cfg;
  typedef struct packed { logic [7:0] lo; logic [7:0] len; } seg_t;
  parameter seg_t SegDef = '{lo: 8'd0, len: 8'd1};
  parameter seg_t [2:0] Segs = '{
    '{lo: 8'd5, len: 8'd2},
    '{lo: 8'd2, len: 8'd3},
    '{lo: 8'd0, len: 8'd2}
  };
endpackage
module dut import cfg::*; (output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : gk
    if (Segs[k].len == 8'd2) begin : g2
      assign o[k] = 1'b1;
    end else begin : gn
      assign o[k] = 1'b0;
    end
  end
endmodule
