package pd;
  parameter int unsigned W = 4*8;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef enum logic [1:0] { M0 = 2'd0, M1 = 2'd1 } mode_e;
  typedef struct packed { logic m; logic [W-1:0] pre; mode_e mode; } cfg_t;
  typedef union packed { logic [34:0] raw; cfg_t c; } u_t;
  parameter cfg_t C1 = '{m: 1'b0, pre: W'({HI, LO}), mode: M1};
  parameter cfg_t C2 = '{m: 1'b1, pre: W'(LO), mode: M0};
  parameter u_t U1 = 35'h5;
  parameter cfg_t S1 = 35'h5;
endpackage
module m #(parameter pd::cfg_t X [1] = '{pd::S1}) (output logic [34:0] o);
  assign o = X[0];
endmodule
module dut (output logic [34:0] o);
  m u (.o(o));
endmodule
