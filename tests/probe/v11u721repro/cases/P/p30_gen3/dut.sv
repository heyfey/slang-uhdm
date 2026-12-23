module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign y = 4'(PKD[i]);
endmodule
module top (input logic i, output logic [3:0] y [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    dut u (.i(i), .y(y[k]));
  end
endmodule
