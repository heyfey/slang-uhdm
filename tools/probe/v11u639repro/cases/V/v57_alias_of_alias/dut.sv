typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
typedef l2_t l2b_t;
module dut (output logic [7:0] o);
  assign o = l2b_t'{a: 4'd1, default: '0};
endmodule
