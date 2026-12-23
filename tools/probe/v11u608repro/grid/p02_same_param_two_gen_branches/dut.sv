module top #(parameter int SEL = 1) (output logic [7:0] o);
  if (SEL) begin : g
    localparam int K = 3;
    assign o = K;
  end else begin : g
    localparam int K = 5;
    assign o = K;
  end
endmodule
