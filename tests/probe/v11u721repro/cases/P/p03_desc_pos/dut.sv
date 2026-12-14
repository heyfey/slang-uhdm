module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{4'd9, 4'd10}, '{4'd11, 4'd12}};
  assign y = 4'(PKD[i]);
endmodule
