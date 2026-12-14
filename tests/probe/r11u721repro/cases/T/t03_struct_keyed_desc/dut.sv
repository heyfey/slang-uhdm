module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t TBD [1:0] = '{0: '{x: 4'd5, y: 4'd6}, 1: '{x: 4'd7, y: 4'd8}};
  assign y = TBD[i].x;
endmodule
