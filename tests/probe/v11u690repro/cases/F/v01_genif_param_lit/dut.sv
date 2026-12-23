module top #(parameter int K = 2) (output logic o);
  if (K == 2) begin : h
    localparam bit H = K <= 2;
    assign o = H;
  end
endmodule
