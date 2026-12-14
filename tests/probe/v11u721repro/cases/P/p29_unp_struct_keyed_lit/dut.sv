module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t PKD [1:0] = '{1: 8'h9A, 0: 8'hBC};
  assign y = 4'(PKD[i]);
endmodule
