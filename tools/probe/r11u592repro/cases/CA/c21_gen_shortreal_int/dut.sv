module top (output logic [31:0] q);
  if (1) begin : g
    shortreal a;
    assign a = 2;
  end
  assign q = 0;
endmodule
