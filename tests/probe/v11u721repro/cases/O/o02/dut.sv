module tbl (input logic sel, output logic [3:0] a);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  parameter pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign a = PKD[sel].x;
endmodule
module top (input logic sel, output logic [3:0] o);
  tbl #(.PKD(16'h1234)) u2 (.sel(sel), .a(o));
endmodule
