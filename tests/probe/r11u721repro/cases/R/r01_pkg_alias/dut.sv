package p;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
endpackage
module dut (input logic i, output logic [3:0] y);
  typedef p::pair_t rule_t;
  localparam rule_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  assign y = PKD[i].x;
endmodule
