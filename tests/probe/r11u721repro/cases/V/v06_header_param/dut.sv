module m #(parameter type T = logic [7:0]) (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign y = PKD[i].x;
endmodule
module dut (input logic i, output logic [3:0] y);
  m u (.i(i), .y(y));
endmodule
