module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] r1, r2);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t f1(logic [7:0] dv, rec_t src);
    rec_t acc;
    acc = src;
    acc.hi = dv[5:0];
    return acc;
  endfunction
  function automatic rec_t f2(logic [7:0] dv, rec_t src);
    rec_t acc;
    acc = src;
    acc.hi = dv[7:2];
    return acc;
  endfunction
  assign r2 = f2(din, {din, sel});
  assign r1 = f1(din, {din, sel});
endmodule
