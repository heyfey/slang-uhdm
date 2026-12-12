module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut #(parameter int unsigned IdxWidth = 2) (input logic [3:0] id, output logic [5:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  for (genvar i = 0; i < 3; i++) begin : g
    leaf #(.IW(2)) ua (.pop(r.id[IdxWidth-1:0]), .o(oa[2*i+:2]));
  end
endmodule
module top (input logic [3:0] id, output logic [5:0] oa);
  dut #(.IdxWidth(2)) d (.id(id), .oa(oa));
endmodule
