module sub(input logic [7:0] din, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(logic [7:0] dv);
    rec_t acc;
    acc.hi[3:0] = dv[3:0];
    return acc;
  endfunction
  assign res = mk(din);
endmodule
module dut(input logic [7:0] din, d2, output logic [11:0] r1, r2);
  sub u0(din, r1);
  sub u1(d2, r2);
endmodule
