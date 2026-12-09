class C;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } cs_t;
endclass
module dut (output logic [7:0] o);
  always_comb o = C::cs_t'{a: 4'd1, default: '0};
endmodule
