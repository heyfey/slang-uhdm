typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output l2_t o);
  assign o = type(o)'{a: 4'd1, default: '0};
endmodule
