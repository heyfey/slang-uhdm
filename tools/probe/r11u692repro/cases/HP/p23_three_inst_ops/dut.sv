module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa, output logic [1:0] ob, output logic [1:0] oc);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) ua (.pop(r.id[IdxWidth-1:0]), .o(oa));
  leaf #(.IW(2)) ub (.pop(r.id[IdxWidth+1:IdxWidth]), .o(ob));
  leaf #(.IW(2)) uc (.pop(r.id[IdxWidth:IdxWidth-1]), .o(oc));
endmodule
