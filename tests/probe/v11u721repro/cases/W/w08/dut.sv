module ma (input logic sel, output logic [7:0] o);
  typedef enum logic [3:0] {A, B, C} w_t;
  typedef struct packed { w_t x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: B, y: 4'd10}, '{x: C, y: 4'd12}};
  assign o = 8'(PKD[sel]);
endmodule
module top (input logic sel, output logic [7:0] o);
  ma a0 (.sel(sel), .o(o));
endmodule
