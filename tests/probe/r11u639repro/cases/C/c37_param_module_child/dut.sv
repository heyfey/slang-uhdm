typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module sub #(parameter logic [3:0] P = 4'd1) (output l2_t o);
  always_comb o = l2_t'{a: P, default: '0};
endmodule
module dut (output l2_t o1, output l2_t o2);
  sub u1(.o(o1));
  sub #(.P(4'd7)) u2(.o(o2));
endmodule
