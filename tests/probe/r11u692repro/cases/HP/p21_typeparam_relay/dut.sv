module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module mid #(parameter type resp_t = logic) (input resp_t r_i, output logic [1:0] oa);
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) ua (.pop(r_i.id[IdxWidth-1:0]), .o(oa));
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  mid #(.resp_t(s_t)) u (.r_i(r), .oa(oa));
endmodule
