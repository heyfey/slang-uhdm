module m (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  localparam pair_t [1:0] RLY = PKD;
  localparam pair_t TBL [2] = '{0: '{x: 4'd1, y: 4'd2}, 1: '{x: 4'd3, y: 4'd4}};
  localparam pair_t TRL [2] = TBL;
  assign y = RLY[i].x ^ TRL[i].y;
endmodule
module dut (input logic i, output logic [3:0] y);
  m u (.i(i), .y(y));
endmodule
