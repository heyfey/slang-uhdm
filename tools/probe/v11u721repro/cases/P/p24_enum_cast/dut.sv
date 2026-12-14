module dut (input logic i, output logic [3:0] y);
  typedef enum logic [7:0] { EA = 8'h9A, EB = 8'hBC } pair_t;
  localparam pair_t [1:0] PKD = '{pair_t'(8'h9A), pair_t'(8'hBC)};
  assign y = 4'(PKD[i]);
endmodule
