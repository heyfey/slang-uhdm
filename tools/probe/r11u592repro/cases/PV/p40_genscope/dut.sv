module top (output logic [31:0] q);
  if (1) begin : g
    localparam real R = 2.0;
  end
  assign q = 0;
endmodule
