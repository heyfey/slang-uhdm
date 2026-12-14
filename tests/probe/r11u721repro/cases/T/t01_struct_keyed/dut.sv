module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t TBL [2] = '{0: '{x: 4'd1, y: 4'd2}, 1: '{x: 4'd3, y: 4'd4}};
  assign y = TBL[i].x;
endmodule
