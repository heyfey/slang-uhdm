module dut(input logic [7:0] din, input logic [3:0] sel, output logic [5:0] res);
  typedef struct { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic logic [5:0] mk(logic [7:0] dv, logic [1:0] ix);
    rec_t acc;
    acc.hi[3:0] = dv[3:0];
    return acc.hi;
  endfunction
  assign res = mk(din, sel[1:0]);
endmodule
