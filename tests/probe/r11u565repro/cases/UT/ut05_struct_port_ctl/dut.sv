// a $unit:: struct type on an output port
typedef struct packed { logic [2:0] x; logic [2:0] y; } s_t;
module dut(input logic [5:0] a, output $unit::s_t z);
  assign z = a;
endmodule
