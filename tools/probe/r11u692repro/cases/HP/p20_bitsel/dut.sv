module leaf1 (input logic pop, output logic o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] id, output logic oa);
  typedef struct packed { logic [3:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  localparam int unsigned IdxWidth = 2;
  leaf1 ua (.pop(r.id[IdxWidth-1]), .o(oa));
endmodule
