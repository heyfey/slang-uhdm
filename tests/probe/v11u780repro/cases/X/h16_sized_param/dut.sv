module top #(parameter logic [7:0] C = 8'h3c) (output logic [7:0] o);
  if (1) begin : gq
    logic [7:0] w;
    assign w = 8'h0f ^ C;
    assign o = w;
  end
endmodule
