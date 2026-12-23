module dut (input logic i, input logic j, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t UP2 [2][2] = '{'{'{x: 4'd1, y: 4'd2}, '{x: 4'd3, y: 4'd4}},
                                   '{'{x: 4'd5, y: 4'd6}, '{x: 4'd7, y: 4'd8}}};
  assign y = UP2[i][j].x;
endmodule
