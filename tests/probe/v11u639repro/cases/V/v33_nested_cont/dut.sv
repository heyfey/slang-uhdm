typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
typedef struct packed { in_t x; logic [1:0] y; } out_t;
module dut (output out_t o);
  assign o = out_t'{x: in_t'{a: 4'd1, b: 4'd2}, y: 2'd1};
endmodule
