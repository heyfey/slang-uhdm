package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s [1:0] TBL = '{'{WIDTH: 8'd10, kind: 3'b101}, '{WIDTH: 8'd20, kind: 3'b010}};
endpackage
module dut import q::*; (input logic i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
