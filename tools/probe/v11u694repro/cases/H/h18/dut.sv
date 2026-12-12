package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [2] = '{'{WIDTH: 8'd10, kind: 3'b101}, '{WIDTH: 8'd20, kind: 3'b010}};
endpackage
module leaf import q::*; (input logic i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
module dut (input logic i, output logic [10:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    leaf u (i, o[k]);
  end
endmodule
