module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r [2];
  assign r[1] = '{id: id, v: 1'b1};
  assign r[0] = '{id: id, v: 1'b0};
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) ua (.pop(r[1].id[IdxWidth-1:0]), .o(oa));
endmodule
