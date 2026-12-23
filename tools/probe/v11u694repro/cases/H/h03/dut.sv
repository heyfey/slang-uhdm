package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [4] = '{'{WIDTH: '1, kind: '0}, '{WIDTH: 5, kind: 3'b1}, '{WIDTH: 'h7, kind: -1}, '{WIDTH: 8'sd3, kind: 3'o7}};
endpackage
module dut import q::*; (input logic [1:0] i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
