module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t UPD [1:0] = '{'{4'd13, 4'd14}, '{4'd15, 4'd0}};
  assign y = UPD[i].x;
endmodule
