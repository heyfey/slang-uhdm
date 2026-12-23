package pb;
  parameter int unsigned W = 4*8;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef enum logic [1:0] { M0 = 2'd0, M1 = 2'd1 } mode_e;
  typedef struct packed { logic en; mode_e mode; } sub_t;
  typedef struct packed { logic m; logic [W-1:0] pre; sub_t sub; } cfg_t;
  parameter cfg_t C1 = '{m: 1'b0, pre: W'({HI, LO}), sub: '{en: 1'b1, mode: M1}};
  parameter cfg_t C2 = '{m: 1'b1, pre: W'(LO), sub: '{en: 1'b0, mode: M0}};
endpackage
module rd #(parameter int N = 1, parameter pb::cfg_t Cfg [N] = '{pb::C1})
  (input logic i, output logic [35:0] a, output logic [31:0] b, output logic [1:0] c,
   output logic [35:0] d, output logic [35:0] e, output logic f);
  assign a = Cfg[0];
  assign b = Cfg[0].pre;
  assign c = Cfg[0].sub.mode;
  assign d = Cfg[i ? N-1 : 0];
  always_comb e = Cfg[0];
  assign f = (Cfg[0].sub.mode == pb::M1);
endmodule
module gen #(parameter int N = 2, parameter pb::cfg_t Cfg [N] = '{pb::C1, pb::C2}) (output logic [35:0] o [N]);
  for (genvar g = 0; g < N; g++) begin : gl
    assign o[g] = Cfg[g];
  end
endmodule
module dut (input logic i, output logic [35:0] a [4], output logic [31:0] b [4], output logic [1:0] c [4],
            output logic [35:0] d [4], output logic [35:0] e [4], output logic f [4], output logic [35:0] g [2]);
  rd u0 (.i(i), .a(a[0]), .b(b[0]), .c(c[0]), .d(d[0]), .e(e[0]), .f(f[0]));
  rd u1 (.i(i), .a(a[1]), .b(b[1]), .c(c[1]), .d(d[1]), .e(e[1]), .f(f[1]));
  rd #(.Cfg('{pb::C2})) u2 (.i(i), .a(a[2]), .b(b[2]), .c(c[2]), .d(d[2]), .e(e[2]), .f(f[2]));
  rd #(.N(2), .Cfg('{pb::C2, pb::C1})) u3 (.i(i), .a(a[3]), .b(b[3]), .c(c[3]), .d(d[3]), .e(e[3]), .f(f[3]));
  gen u4 (.o(g));
endmodule
