module dut(input logic [7:0] din, d2, input logic [3:0] sel, output logic [11:0] r1, r2);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(logic [7:0] dv);
    rec_t acc;
    acc.hi[3:0] = dv[3:0];
    return acc;
  endfunction
  assign r1 = mk(din);
  assign r2 = mk(d2);
endmodule
