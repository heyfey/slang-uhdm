module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t TBD [1:0] = '{'{4'd5, 4'd6}, '{4'd7, 4'd8}};
  assign y = TBD[i].x;
endmodule
