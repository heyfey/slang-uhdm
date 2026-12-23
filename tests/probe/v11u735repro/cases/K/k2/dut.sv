package pc;
  parameter int unsigned W = 4*8;
  parameter int unsigned HALF = 16;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef struct packed { logic en; logic [1:0] k; } sub_t;
  typedef struct packed { logic m; logic [W-1:0] pre; sub_t sub; } cfg_t;
  parameter sub_t SUBC = '{en: 1'b1, k: 2'd2};
  parameter cfg_t K = '{m: 1'b0, pre: 32'({HI, LO}), sub: '{en: 1'b0, k: 2'(HI)}};
endpackage
module m #(parameter pc::cfg_t A [1] = '{pc::K}) (output logic [35:0] o);
  assign o = A[0];
endmodule
module dut (output logic [35:0] o);
  m u (.o(o));
endmodule
