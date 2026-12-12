interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module m (fi.rx r[2], output logic [3:0] y [2]);
  for (genvar i = 0; i < 2; ++i) begin : g
    always_comb begin y[i] = r[i].flit[i]; end
  end
endmodule
module top (output logic [3:0] y [2]);
  fi r[2]();
  m u (.r(r), .y(y));
endmodule
