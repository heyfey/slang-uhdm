package pb;
  parameter int unsigned W = 4*8;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef enum logic [1:0] { M0 = 2'd0, M1 = 2'd1 } mode_e;
  typedef struct packed { logic en; mode_e mode; } sub_t;
  typedef struct packed { logic m; logic [W-1:0] pre; sub_t sub; } cfg_t;
  parameter cfg_t C1 = '{m: 1'b0, pre: W'({HI, LO}), sub: '{en: 1'b1, mode: M1}};
endpackage
module rd #(parameter int N = 1, parameter pb::cfg_t Cfg [N] = '{pb::C1})
  (input logic i, output logic [35:0] y);
  for (genvar g = 0; g < N; g++) begin : gl
    assign y = Cfg[g];
  end
endmodule
module dut (input logic i, output logic [35:0] y [2]);
  rd u0 (.i(i), .y(y[0]));
  rd u1 (.i(i), .y(y[1]));
endmodule
