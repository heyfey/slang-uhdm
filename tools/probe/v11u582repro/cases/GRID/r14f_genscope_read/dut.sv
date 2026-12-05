module top (output logic [31:0] q);
  localparam real P = 3.5;
  if (1) begin : g
    assign q = P;
  end
endmodule
