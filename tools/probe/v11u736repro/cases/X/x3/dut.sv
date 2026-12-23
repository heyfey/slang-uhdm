package cfg_pkg;
  parameter int W = 2;
  typedef struct packed { logic [W-1:0] id; logic en; } rec_t;
  parameter rec_t TBL [2] = '{ '{ id: 2'd1, en: 1'b1 }, '{ id: 2'd2, en: 1'b0 } };
endpackage
module ma (output logic o);
  assign o = cfg_pkg::TBL[0].en;
endmodule
module top(output logic o);
  ma ua(.o(o));
endmodule
