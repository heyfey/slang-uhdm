module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t PKD [0:1] = '{1: '{x: 4'd9, y: 4'd10}, 0: '{x: 4'd11, y: 4'd12}};
  assign y = 4'(PKD[i]);
endmodule
