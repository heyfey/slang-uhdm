package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [2][2] = '{'{'{WIDTH: 8'd1, kind: 3'd1}, '{WIDTH: 8'd2, kind: 3'd2}}, '{'{WIDTH: 8'd3, kind: 3'd3}, '{WIDTH: 8'd4, kind: 3'd4}}};
endpackage
module dut import q::*; (input logic i, j, output logic [10:0] o);
  assign o = TBL[i][j];
endmodule
