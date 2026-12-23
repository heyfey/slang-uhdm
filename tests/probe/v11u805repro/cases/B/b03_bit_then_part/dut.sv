module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(logic [7:0] dv);
    rec_t acc;
    acc.hi[3] = dv[0];
    acc.hi[1:0] = dv[2:1];
    return acc;
  endfunction
  assign res = mk(din);
endmodule
