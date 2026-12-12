module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [1:0] id, output logic [3:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign oa = r.id;
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) ua (.pop(id), .o(r.id[IdxWidth-1:0]));
endmodule
