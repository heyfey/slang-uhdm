module m (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign y = PKD[i].x;
endmodule
module dut (output logic [3:0] y0, output logic [3:0] y1);
  m u0 (.i(1'b0), .y(y0));
  m u1 (.i(1'b1), .y(y1));
endmodule
