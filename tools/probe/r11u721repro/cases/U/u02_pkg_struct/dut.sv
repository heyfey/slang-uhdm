package p;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
endpackage
module dut (input logic i, output logic [3:0] y);
  localparam p::pair_t TBD [1:0] = '{'{x: 4'd5, y: 4'd6}, '{x: 4'd7, y: 4'd8}};
  assign y = TBD[i].x;
endmodule
