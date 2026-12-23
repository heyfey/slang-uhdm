module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } b_t;
  typedef struct packed { b_t b; logic w; } s_t;
  s_t r;
  assign r = '{b: '{id: id, v: 1'b1}, w: 1'b0};
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) ua (.pop(r.b.id[IdxWidth-1:0]), .o(oa));
endmodule
