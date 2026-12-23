module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [2:0] hi; logic [2:0] lo; } rec_t;
  function automatic logic [11:0] mk(logic [7:0] dv, logic [1:0] ix);
    rec_t [1:0] acc;
    acc[1].hi[2] = dv[0];
    return acc;
  endfunction
  assign res = mk(din, sel[1:0]);
endmodule
