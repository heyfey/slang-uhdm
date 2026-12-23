interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module top (output logic [3:0] y [2]);
  fi r[2]();
  for (genvar i = 0; i < 2; ++i) begin : g
    always_comb y[i] = r[i+0].flit[0];
  end
endmodule
