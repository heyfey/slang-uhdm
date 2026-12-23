interface fi; logic [1:0][3:0] flit; logic [1:0] valid; modport rx (input flit, valid); endinterface
module top #(parameter bit EN = 1) (output logic [3:0] y);
  fi r[2]();
  if (EN) begin : gi
    localparam int Q = 1;
    assign y = r[Q].flit[8'd1];
  end
endmodule
