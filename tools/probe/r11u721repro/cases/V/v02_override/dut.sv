module m #(parameter int K = 0) (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  localparam pair_t TBD [1:0] = '{0: '{x: 4'd5, y: 4'd6}, 1: '{x: 4'd7, y: 4'd8}};
  assign y = K ? PKD[i].x : TBD[i].y;
endmodule
module dut (input logic i, output logic [3:0] y0, output logic [3:0] y1);
  m #(.K(1)) u0 (.i(i), .y(y0));
  m u1 (.i(i), .y(y1));
endmodule
