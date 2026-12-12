interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module top (output logic [3:0] y [2]);
  fi r[2]();
  always_comb y[0] = r[1].flit[0];
endmodule
