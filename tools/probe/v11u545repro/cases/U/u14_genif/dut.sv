module top #(parameter int P = 1) (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'h1, 8'hC3};
  if (P == 1) begin : g
    assign o = T[1];
  end else begin : h
    assign o = T[0];
  end
endmodule
