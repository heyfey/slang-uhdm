module top #(parameter int P = 5) (output logic [31:0] o);
  if ((P ^ 3) == 6) begin : gq
    logic [31:0] w;
    assign w = 32'd1;
    assign o = w;
  end else begin : gr
    assign o = 32'd0;
  end
endmodule
