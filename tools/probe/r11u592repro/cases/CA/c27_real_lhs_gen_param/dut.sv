module top (output logic [31:0] q);
  if (1) begin : g
    localparam real P = 3.0;
    real a;
    assign a = P;
  end
  assign q = 0;
endmodule
