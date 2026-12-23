package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
  function automatic l2_t mk(logic [3:0] x);
    return l2_t'{a: x, default: '0};
  endfunction
endpackage
module dut (input logic [3:0] i, output logic [7:0] o);
  always_comb o = p::mk(i);
endmodule
