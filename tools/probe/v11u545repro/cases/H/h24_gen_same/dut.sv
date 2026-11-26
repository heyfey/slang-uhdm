module top #(parameter int P = 1) (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'h0, 8'b1010_0101};
  if (P == 1) begin : g
    assign o = T[1];
  end
endmodule
