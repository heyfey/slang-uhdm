package pr;
  typedef enum logic [1:0] { LVL_U = 2'b00, LVL_S = 2'b01, LVL_M = 2'b11 } lvl_e;
  typedef struct packed { logic mprv; lvl_e mpp; logic tw; } status_t;
  parameter status_t RST_VAL = '{mprv: 1'b0, mpp: LVL_U, tw: 1'b0};
  parameter logic [7:0] PA = 8'h1e;
  parameter logic [7:0] PB = 8'h3c;
endpackage
module leaf #(parameter int unsigned Width = 4, parameter logic [Width-1:0] ResetValue = '0,
              parameter bit Upd = 1'b0, parameter logic [15:0] Perm = '0)
  (output logic [Width-1:0] o, output logic u, output logic [15:0] p);
  assign o = ResetValue;
  assign u = Upd;
  assign p = Perm;
endmodule
module mid #(parameter logic [15:0] Perm = 16'h0, parameter int unsigned Cnt = 10)
  (output logic [15:0] p, output logic [3:0] o, output logic u);
  leaf #(.Width(4), .ResetValue({pr::RST_VAL}), .Upd(Cnt == 10), .Perm(Perm)) l (.o(o), .u(u), .p(p));
endmodule
module dut import pr::*; (output logic [15:0] p [4], output logic [3:0] o [6], output logic u [6]);
  logic [15:0] q0, q1;
  mid #(.Perm({PA, PB})) m0 (.p(p[0]), .o(o[0]), .u(u[0]));
  mid #(.Perm({PB, PA}), .Cnt(3)) m1 (.p(p[1]), .o(o[1]), .u(u[1]));
  mid m2 (.p(p[2]), .o(o[2]), .u(u[2]));
  leaf #(.Width(4), .ResetValue({RST_VAL}), .Upd(1'b1), .Perm({PA, PB})) l3 (.o(o[3]), .u(u[3]), .p(p[3]));
  leaf #(.Width(2), .ResetValue({LVL_M}), .Upd(PA == 8'h1e)) l4 (.o(o[4][1:0]), .u(u[4]), .p(q0));
  leaf #(.Width(4), .ResetValue({1'b1, LVL_S, 1'b0}), .Upd(PA > PB)) l5 (.o(o[5]), .u(u[5]), .p(q1));
  assign o[4][3:2] = '0;
endmodule
