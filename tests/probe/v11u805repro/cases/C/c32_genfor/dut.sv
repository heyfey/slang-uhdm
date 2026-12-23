module dut(input logic [7:0] din, input logic [3:0] sel, output logic [35:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(rec_t src, logic [7:0] dv);
    rec_t acc;
    acc = src;
    acc.hi[2:0] = dv[2:0];
    return acc;
  endfunction
  for (genvar g = 0; g < 3; g++) begin : gl
    assign res[g*12 +: 12] = mk({din, sel}, din);
  end
endmodule
