module dut (input logic i, output logic [3:0] y);
  typedef union packed { logic [15:0] x; logic [15:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{16'h9ABC, 16'hDEF0};
  assign y = 4'(PKD[i]);
endmodule
