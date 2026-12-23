module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] r1, r2);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t f1(logic [7:0] dv);
    rec_t acc;
    acc.hi[1] = dv[0];
    return acc;
  endfunction
  function automatic rec_t f2(logic [7:0] dv);
    rec_t acc;
    acc.hi[3:2] = dv[5:4];
    return acc;
  endfunction
  assign r1 = f1(din);
  assign r2 = f2(din);
endmodule
