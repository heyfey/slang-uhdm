package cfg_pkg;
  parameter int W = 2;
  parameter struct packed { logic [W-1:0] id; logic en; } TBL [2] = '{ '{ id: 2'd1, en: 1'b1 }, '{ id: 2'd2, en: 1'b0 } };
  parameter struct packed { logic [W:0] id; logic en; } TBX [2] = '{ '{ id: 3'd1, en: 1'b1 }, '{ id: 3'd2, en: 1'b0 } };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
