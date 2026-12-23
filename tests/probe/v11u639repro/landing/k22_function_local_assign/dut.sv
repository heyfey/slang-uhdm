typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output l2_t o);
  function automatic l2_t f();
    l2_t t;
    t = l2_t'{a: 4'd1, b: 4'd2};
    return t;
  endfunction
  always_comb o = f();
endmodule
