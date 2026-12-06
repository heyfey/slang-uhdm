module top (output logic [31:0] q);
  logic [7:0] a;
  for (genvar i = 0; i < 1; i++) begin : g
    assign a = i;
  end
  assign q = 0;
endmodule
