module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  class C;
    static function rec_t mk(logic [7:0] dv, logic [1:0] ix, rec_t src);
      rec_t acc;
      acc = src;
      acc.hi = dv[5:0];
      return acc;
    endfunction
  endclass
  assign res = C::mk(din, sel[1:0], {din, sel});
endmodule
