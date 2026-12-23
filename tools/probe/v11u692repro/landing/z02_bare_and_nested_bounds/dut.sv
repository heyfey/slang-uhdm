module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [7:0] id, output logic [1:0] o0, o1, o2, o3);
  typedef struct packed { logic [7:0] id; logic v; } s_t;
  s_t r;
  assign r = '{id: id, v: 1'b1};
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) u0 (.pop(r.id[IdxWidth+1:IdxWidth]), .o(o0));
  leaf #(.IW(2)) u1 (.pop(r.id[(IdxWidth*2)-1:IdxWidth]), .o(o1));
  leaf #(.IW(2)) u2 (.pop(r.id[IdxWidth-1:0]), .o(o2));
  leaf #(.IW(2)) u3 (.pop(r.id[IdxWidth:IdxWidth-1]), .o(o3));
endmodule
module top (input logic [7:0] id, output logic [1:0] a0, a1, a2, a3, b0, b1, b2, b3);
  dut x0 (id, a0, a1, a2, a3);
  dut x1 (~id, b0, b1, b2, b3);
endmodule
