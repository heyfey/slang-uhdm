interface bus #(parameter int unsigned W = 4) ();
  typedef struct packed { logic [7:0] id; logic v; } s_t;
  s_t r;
endinterface
module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [7:0] id, output logic [1:0] o [8], output logic p0, p1);
  typedef struct packed { logic [7:0] id; logic v; } s_t;
  s_t r;
  logic [7:0] plain;
  assign r = '{id: id, v: 1'b1};
  assign plain = id;
  localparam int unsigned W2 = 2;
  bus b0 ();
  assign b0.r = r;
  leaf #(.IW(2)) u0 (.pop(r.id[W2 +: 2]), .o(o[0]));
  leaf #(.IW(2)) u1 (.pop(r.id[W2+1 -: 2]), .o(o[1]));
  leaf #(.IW(2)) u2 (.pop(plain[W2-1:0]), .o(o[2]));
  leaf #(.IW(2)) u3 (.pop(b0.r.id[W2-1:0]), .o(o[3]));
  leaf #(.IW(1)) u4 (.pop(r.id[W2]), .o(p0));
  leaf #(.IW(2)) u5 (.pop({r.id[W2-1:1], r.v}), .o(o[4]));
  leaf #(.IW(2)) u6 (.pop(r.id[W2-1:0] ^ 2'b01), .o(o[5]));
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam int unsigned GW = 2;
    leaf #(.IW(2)) u (.pop(r.id[GW-1+g:g]), .o(o[6+g]));
  end
  leaf #(.IW(1)) u7 (.pop(r.id[W2-1:W2-1]), .o(p1));
  wire [1:0] ca;
  assign ca = r.id[W2-1:0];
endmodule
module top (input logic [7:0] id, output logic [1:0] a [8], output logic [1:0] b [8], output logic a0, a1, b0, b1);
  dut x0 (id, a, a0, a1);
  dut x1 (~id, b, b0, b1);
endmodule
