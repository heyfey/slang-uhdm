module ma #(parameter int W = 4) (input logic sel, output logic [7:0] o);
  typedef logic [W-1:0] w_t;
  typedef struct packed { w_t x; w_t y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign o = 8'(PKD[sel]);
endmodule
module top (input logic sel, output logic [7:0] o [2]);
  ma a0 (.sel(sel), .o(o[0]));
  ma #(.W(8)) a1 (.sel(sel), .o(o[1]));
endmodule
