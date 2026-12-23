module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic [1:0] oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  localparam int unsigned A = 1; localparam int unsigned B = 1;
  leaf #(.IW(2)) ua (.pop(r.id[A+B-1:0]), .o(oa));
endmodule
