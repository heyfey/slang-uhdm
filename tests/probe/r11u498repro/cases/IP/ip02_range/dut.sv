package p;
  typedef struct packed { int DAT; int ADR; } cfg_t;
endpackage
module top #(parameter p::cfg_t CFG = '{DAT: 4, ADR: 2}) (output logic [3:0] o);
  logic [CFG.DAT-1:0] w;
  assign w = 4'h9;
  assign o = w;
endmodule
