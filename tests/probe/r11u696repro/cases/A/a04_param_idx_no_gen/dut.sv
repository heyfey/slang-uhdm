interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module m #(parameter int P = 1) (fi.rx r[2], output logic [3:0] y [2]);
  always_comb y[0] = r[P].flit[0];
endmodule
module top (output logic [3:0] y [2]);
  fi r[2]();
  m u (.r(r), .y(y));
endmodule
