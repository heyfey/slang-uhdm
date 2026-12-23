typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module sub (input logic [3:0] i, output logic [7:0] o);
  always_comb o = l2_t'{a: i, default: '0};
endmodule
module dut (input logic [3:0] i, output logic [7:0] o1, o2);
  sub u1(.i(i), .o(o1));
  sub u2(.i(i), .o(o2));
endmodule
