module dut (input logic [3:0] id, output logic oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  localparam int unsigned IdxWidth = 2;
  and g0 (oa, r.id[IdxWidth-1], r.v);
endmodule
