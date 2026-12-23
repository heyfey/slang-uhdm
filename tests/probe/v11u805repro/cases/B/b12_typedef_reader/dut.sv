module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res, output logic [5:0] o2);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  rec_t other;
  function automatic rec_t mk(logic [7:0] dv);
    rec_t acc;
    acc.hi[3:0] = dv[3:0];
    return acc;
  endfunction
  assign other = {sel, din};
  assign o2 = other.hi;
  assign res = mk(din);
endmodule
