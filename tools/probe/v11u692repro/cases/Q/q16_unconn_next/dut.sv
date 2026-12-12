module leaf2 #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, input logic v, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa, ob);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  logic v;
  assign r = '{id: id, v: 1'b1};
  assign v = 1'b0;
  localparam int unsigned IdxWidth = 2;
  leaf2 #(.IW(2)) ua (.pop(r.id[IdxWidth-1:0]), .v, .o(oa));
  leaf2 #(.IW(2)) ub (.pop(r.id[IdxWidth:IdxWidth-1]), .v(), .o(ob));
endmodule
