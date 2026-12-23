module dut(input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  function automatic logic [11:0] mk(logic [7:0] dv, logic [11:0] raw);
    struct packed { logic [5:0] hi; logic [5:0] lo; } acc;
    acc = raw;
    acc.hi = dv[5:0];
    return acc;
  endfunction
  assign res = mk(din, {din, sel});
endmodule
