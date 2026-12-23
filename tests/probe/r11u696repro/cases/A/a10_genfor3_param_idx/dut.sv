interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module m #(parameter int P = 0) (fi.rx r[2], output logic [3:0] y);
  assign y = r[P].flit[1];
endmodule
module top (output logic [3:0] y [3]);
  fi r[2]();
  for (genvar k = 0; k < 3; ++k) begin : gk
    m #(.P(k % 2)) u (.r(r), .y(y[k]));
  end
endmodule
