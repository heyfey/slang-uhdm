module tbl (input logic sel, output logic [3:0] a);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  parameter pair_t UPD [1:0] = '{'{x: 4'd13, y: 4'd14}, '{x: 4'd15, y: 4'd0}};
  assign a = UPD[sel].y;
endmodule
module top (input logic sel, output logic [3:0] o [2]);
  tbl u0 (.sel(sel), .a(o[0]));
  tbl #(.UPD('{'{x: 4'd1, y: 4'd1}, '{x: 4'd2, y: 4'd2}})) u3 (.sel(sel), .a(o[1]));
endmodule
