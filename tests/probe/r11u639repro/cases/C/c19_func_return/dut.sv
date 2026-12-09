typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [3:0] i, output logic [7:0] o);
  function automatic l2_t mk(logic [3:0] x);
    return l2_t'{a: x, default: '0};
  endfunction
  always_comb o = mk(i);
endmodule
