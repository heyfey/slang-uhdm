module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef union packed { logic [11:0] w; struct packed { logic [5:0] hi; logic [5:0] lo; } h; } rec_t;
  function automatic rec_t mk(rec_t src, logic [7:0] dv, logic [1:0] ix);
    rec_t acc;
    acc.w[3:0] = dv[3:0];
    return acc;
  endfunction
  rec_t wv, sv0;
  assign sv0 = {din, sel};
  assign wv = mk(sv0, din, sel[1:0]);
  assign res = wv;
endmodule
