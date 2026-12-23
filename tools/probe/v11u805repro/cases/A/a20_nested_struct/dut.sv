module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [3:0] p; logic [3:0] q; } in_t;
  typedef struct packed { in_t inr; logic [3:0] tl; } rec_t;
  function automatic rec_t mk(rec_t src, logic [7:0] dv, logic [1:0] ix);
    rec_t acc;
    acc.inr.p[2] = dv[0];
    return acc;
  endfunction
  rec_t wv, sv0;
  assign sv0 = {din, sel};
  assign wv = mk(sv0, din, sel[1:0]);
  assign res = wv;
endmodule
