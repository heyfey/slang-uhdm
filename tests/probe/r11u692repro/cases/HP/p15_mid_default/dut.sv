module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module mid #(parameter int unsigned IdxWidth = 2) (input logic [3:0] id, output logic [1:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  leaf #(.IW(2)) ua (.pop(r.id[IdxWidth-1:0]), .o(oa));
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa, output logic [1:0] ob);
  mid m1 (.id(id), .oa(oa));
  mid m2 (.id(id), .oa(ob));
endmodule
