package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [3] = '{'{default: 3'd2}, '{WIDTH: 8'd4, default: 3'd1}, '{kind: 3'd7, default: 8'd0}};
endpackage
module dut import q::*; (input logic [1:0] i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
