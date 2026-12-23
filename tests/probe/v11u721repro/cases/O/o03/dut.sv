module tbl (input logic sel, output logic [3:0] a);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  parameter pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign a = PKD[sel].x;
endmodule
module top (input logic sel, output logic [3:0] o);
  for (genvar k = 0; k < 1; k++) begin : g
    tbl u4 (.sel(sel), .a(o));
  end
endmodule
