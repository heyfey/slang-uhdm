typedef logic [3:0] nib_t;
typedef struct packed { nib_t a; logic [7:0] b; } tn_t;
module dut (output tn_t o);
  always_comb o = tn_t'{nib_t: 4'd7, default: '0};
endmodule
