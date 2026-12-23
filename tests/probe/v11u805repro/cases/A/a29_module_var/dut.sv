module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  rec_t mv;
  function automatic logic [11:0] mk(logic [7:0] dv, logic [1:0] ix);
    mv.hi[3:0] = dv[3:0];
    return dv;
  endfunction
  assign res = mk(din, sel[1:0]);
endmodule
