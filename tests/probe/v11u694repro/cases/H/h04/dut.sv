package q;
  typedef struct packed { logic [3:0] lo; logic [3:0] hi; } pair_s;
  typedef struct packed { pair_s p; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [2] = '{'{p: '{lo: 4'h1, hi: 4'h2}, kind: 3'd1}, '{p: '{lo: 4'h3, hi: 4'h4}, kind: 3'd2}};
endpackage
module dut import q::*; (input logic i, output logic [10:0] o);
  assign o = TBL[i];
endmodule
