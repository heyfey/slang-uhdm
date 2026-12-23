package cfg_pkg;
  parameter int W = 2;
  typedef struct packed { logic [W-1:0] id; logic en; } rec_t;
  parameter rec_t TBL [2] = '{ '{ id: 2'd1, en: 1'b1 }, '{ id: 2'd2, en: 1'b0 } };
endpackage
module ma import cfg_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
module mb import cfg_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule
module top(output logic o1, output logic o2);
  ma ua(.o(o1));
  mb ub(.o(o2));
endmodule
