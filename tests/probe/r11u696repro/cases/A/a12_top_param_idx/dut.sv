interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module top #(parameter int P = 1) (output logic [3:0] y [2]);
  fi r[2]();
  always_comb y[0] = r[P].flit[0];
endmodule
