module top (output logic [31:0] q);
  real a;
  for (genvar i = 0; i < 1; i++) begin : g
    assign a = 8'(i + 3);
  end
  assign q = 0;
endmodule
