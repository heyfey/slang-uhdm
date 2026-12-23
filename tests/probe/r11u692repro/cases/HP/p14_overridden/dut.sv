module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module mid #(parameter int unsigned IdxWidth = 3) (input logic [3:0] id, output logic [1:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  leaf #(.IW(2)) ua (.pop(r.id[IdxWidth-1:0]), .o(oa));
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa);
  mid #(.IdxWidth(2)) m (.id(id), .oa(oa));
endmodule
