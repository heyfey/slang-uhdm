module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic [5:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int unsigned IdxWidth = 2;
    leaf #(.IW(2)) ua (.pop(r.id[IdxWidth-1:0]), .o(oa[2*i+:2]));
  end
endmodule
