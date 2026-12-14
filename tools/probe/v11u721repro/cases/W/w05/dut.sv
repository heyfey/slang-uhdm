module ma #(parameter int W = 4) (input logic sel, output logic [7:0] o);
  typedef logic [W-1:0] w_t;
  typedef struct packed { w_t x; w_t y; } pair_t;
  localparam pair_t ONE = '{x: 4'd9, y: 4'd10};
  assign o = 8'(ONE);
endmodule
module top (input logic sel, output logic [7:0] o);
  ma a0 (.sel(sel), .o(o));
endmodule
