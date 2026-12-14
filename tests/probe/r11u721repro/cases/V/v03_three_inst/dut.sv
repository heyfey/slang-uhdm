module m (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t TBL [2] = '{0: '{x: 4'd1, y: 4'd2}, 1: '{x: 4'd3, y: 4'd4}};
  localparam pair_t UPD [1:0] = '{'{x: 4'd13, y: 4'd14}, '{x: 4'd15, y: 4'd0}};
  assign y = TBL[i].x ^ UPD[i].y;
endmodule
module dut (input logic i, output logic [3:0] a, output logic [3:0] b, output logic [3:0] c);
  m u0 (.i(i), .y(a));
  m u1 (.i(~i), .y(b));
  m u2 (.i(1'b0), .y(c));
endmodule
