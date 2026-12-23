module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] r1);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(logic [7:0] dv, rec_t src);
    rec_t acc;
    acc = src;
    acc.hi = dv[5:0];
    return acc;
  endfunction
  assign r1 = mk(8'h5a, {din, sel});
endmodule
