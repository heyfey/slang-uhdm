module top (output logic [31:0] q);
  if (1) begin : g
    localparam real P = 3.0;
    assign q = P;
  end
endmodule
