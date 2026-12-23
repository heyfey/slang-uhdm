module top #(parameter bit E = 1) (output logic [7:0] o);
  if (E) begin : g
    logic [1:0][7:0] ini = '{default: 8'hA5};
    assign o = ini[1];
  end
endmodule
