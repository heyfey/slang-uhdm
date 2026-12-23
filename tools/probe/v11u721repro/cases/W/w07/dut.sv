module ma (input logic sel, output logic [7:0] o);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } in_t;
  typedef struct packed { in_t x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign o = 8'(PKD[sel]);
endmodule
module top (input logic sel, output logic [7:0] o);
  ma a0 (.sel(sel), .o(o));
endmodule
