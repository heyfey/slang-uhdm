package base_pkg;
  parameter int W = 2;
  typedef struct packed { logic [W-1:0] id; logic en; } rec_t;
endpackage
package cfg_pkg;
  parameter int W = 3;
  typedef struct packed { logic [W-1:0] id; logic en; } rec_t;
  parameter base_pkg::rec_t TBL [2] = '{ '{ id: 2'd1, en: 1'b1 }, '{ id: 2'd2, en: 1'b0 } };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
