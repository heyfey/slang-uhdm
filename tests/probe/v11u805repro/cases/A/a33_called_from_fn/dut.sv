module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t inner(logic [7:0] dv);
    rec_t acc;
    acc.hi[3:0] = dv[3:0];
    return acc;
  endfunction
  function automatic rec_t outer(logic [7:0] dv);
    return inner(dv);
  endfunction
  assign res = outer(din);
endmodule
