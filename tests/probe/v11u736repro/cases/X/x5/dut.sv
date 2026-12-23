package cfg_pkg;
  parameter int W = 2;
  typedef struct packed { logic [W-1:0] id; logic en; } rec_t;
  parameter rec_t TBL [2] = '{ '{ id: 2'd1, en: 1'b1 }, '{ id: 2'd2, en: 1'b0 } };
endpackage
module ma import cfg_pkg::*; #(parameter int K = 0) (output logic o);
  assign o = K[0];
endmodule
module top(output logic o1, output logic o2);
  ma #(.K(1)) ua(.o(o1));
  ma #(.K(2)) ub(.o(o2));
endmodule
