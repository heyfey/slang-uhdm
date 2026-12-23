module top #(parameter int P = 5) (output logic [31:0] o);
  if (1) begin : gq
    localparam int L = P ^ 6;
    logic [31:0] w;
    assign w = L;
    assign o = w;
  end
endmodule
