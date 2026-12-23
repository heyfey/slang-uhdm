typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module sub (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] x, output logic [7:0] o);
  sub u(.i(l2_t'{a: x, default: '0} | 8'h01), .o(o));
endmodule
