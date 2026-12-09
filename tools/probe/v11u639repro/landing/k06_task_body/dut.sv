typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output l2_t o);
  task automatic set(output l2_t t);
    t = l2_t'{a: 4'd1, b: 4'd2};
  endtask
  always_comb set(o);
endmodule
