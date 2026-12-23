package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [2] = '{'{WIDTH: 8'd10, kind: 3'b101}, '{WIDTH: 8'd20, kind: 3'b010}};
endpackage
module m1 import q::*; (input logic i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
module m2 import q::*; (input logic i, output logic [10:0] o);
  assign o = TBL[~i];
endmodule
module dut (input logic i, output logic [10:0] o1, o2);
  m1 a (i, o1);
  m2 b (i, o2);
endmodule
