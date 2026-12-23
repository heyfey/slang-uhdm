package C;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } cs_t;
endpackage
module dut (output logic [7:0] o);
  assign o = C::cs_t'{a: 4'd1, default: '0};
endmodule
