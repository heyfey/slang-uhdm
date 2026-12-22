module top #(parameter int P = 5) (output logic [31:0] o);
  if (1) begin : gq
    logic [31:0] w;
    assign w = (P ^ 3) ? 32'd7 : 32'd2;
    assign o = w;
  end
endmodule
