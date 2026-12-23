module sub #(parameter int K = 0) (input logic [15:0] din, output logic [23:0] res);
  typedef struct packed { logic [7:0] a; logic [15:0] b; } rec_t;
  function automatic rec_t mk(logic [15:0] dv);
    rec_t acc;
    acc.b[K*8 +: 8] = dv[7:0];
    return acc;
  endfunction
  assign res = mk(din);
endmodule
module dut(input logic [15:0] din, output logic [23:0] r1, r2);
  sub #(.K(0)) u0(din, r1);
  sub #(.K(1)) u1(din, r2);
endmodule
