module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  function automatic rec_t mk(rec_t src, logic [7:0] dv, logic [1:0] ix, int n, logic [11:0] raw);
    rec_t acc;
    acc = src;
    acc.lo = dv[5:0];
    acc.hi = acc.lo;
    return acc;
  endfunction
  rec_t wv, sv0;
  assign sv0 = {din, sel};
  assign wv = mk(sv0, din, sel[1:0], 3, {sel, din});
  assign res = wv;
endmodule
