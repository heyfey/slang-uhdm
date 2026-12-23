interface ifc(input logic [7:0] din, input logic [3:0] sel);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(logic [7:0] dv, logic [1:0] ix);
    rec_t acc;
    acc.hi[3:0] = dv[3:0];
    return acc;
  endfunction
  rec_t wv;
  assign wv = mk(din, sel[1:0]);
endinterface
module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  ifc i0(din, sel);
  assign res = i0.wv;
endmodule
