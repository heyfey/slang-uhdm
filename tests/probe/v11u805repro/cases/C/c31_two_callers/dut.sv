module dut(input logic [7:0] din, d2, input logic [3:0] sel, output logic [11:0] r1, r2);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(rec_t src, logic [7:0] dv);
    rec_t acc;
    acc = src;
    acc.hi[2:0] = dv[2:0];
    return acc;
  endfunction
  assign r1 = mk({din, sel}, din);
  assign r2 = mk({d2, sel}, d2);
endmodule
