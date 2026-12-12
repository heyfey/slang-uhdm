package q;
  typedef enum logic [2:0] {RED, GREEN, BLUE} col_e;
  typedef struct packed { logic [7:0] WIDTH; col_e kind; } cfg_s;
  parameter cfg_s TBL [2] = '{'{WIDTH: 8'd10, kind: GREEN}, '{WIDTH: 8'd20, kind: BLUE}};
endpackage
module dut import q::*; (input logic i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
