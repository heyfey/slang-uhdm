`define HI 7
module top(output logic [7:0] o);
  typedef struct packed { logic [7:0] fa; } el_t;
  el_t sa [2];
  assign sa[1] = '0;
  assign o = sa[1].fa[`HI:0];
endmodule
