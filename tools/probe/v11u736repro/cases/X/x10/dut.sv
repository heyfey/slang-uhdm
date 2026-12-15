package cfg_pkg;
  parameter int W = 2;
  typedef struct packed { logic [W-1:0] id; logic en; } rec_t;
  typedef rec_t tbl_t [2];
  parameter tbl_t TBL = '{ '{ id: 2'd1, en: 1'b1 }, '{ id: 2'd2, en: 1'b0 } };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
