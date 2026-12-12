package pk;
  localparam int unsigned PW = 3;
endpackage
module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut #(parameter int unsigned MP = 2, parameter int unsigned LO = 1)
  (input logic [7:0] id, output logic [1:0] o0, o1, o5, o7, output logic [2:0] o2, o3, o6, output logic [3:0] o4);
  typedef struct packed { logic [7:0] id; logic v; } s_t;
  typedef struct packed { s_t in; logic [3:0] t; } o_t;
  s_t r;
  o_t q;
  s_t arr [2];
  assign r = '{id: id, v: 1'b1};
  assign q = '{in: r, t: id[3:0]};
  assign arr[0] = r;
  assign arr[1] = r;
  localparam int unsigned IdxWidth = 2;
  localparam IdxU = 3;
  leaf #(.IW(2)) u0 (.pop(r.id[IdxWidth-1:0]), .o(o0));
  leaf #(.IW(2)) u1 (.pop(r.id[MP-1:0]), .o(o1));
  leaf #(.IW(3)) u2 (.pop(r.id[IdxU-1:0]), .o(o2));
  leaf #(.IW(3)) u3 (.pop(r.id[pk::PW-1:0]), .o(o3));
  leaf #(.IW(4)) u4 (.pop(q.in.id[IdxWidth+MP-1:0]), .o(o4));
  leaf #(.IW(2)) u5 (.pop(r.id[IdxWidth:LO]), .o(o5));
  leaf #(.IW(3)) u6 (.pop(arr[1].id[IdxU-1:0]), .o(o6));
  leaf #(.IW(2)) u7 (.pop(r.id[$clog2(IdxU)+1-1:1]), .o(o7));
endmodule
module top (input logic [7:0] id, output logic [1:0] a0, a1, a5, a7, b0, b1, b5, b7, output logic [2:0] a2, a3, a6, b2, b3, b6, output logic [3:0] a4, b4);
  dut x0 (id, a0, a1, a5, a7, a2, a3, a6, a4);
  dut #(.MP(2), .LO(1)) x1 (~id, b0, b1, b5, b7, b2, b3, b6, b4);
endmodule
