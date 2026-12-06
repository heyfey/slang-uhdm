module top (output logic [31:0] q);
  logic [15:0] a;
  if (1) begin : g
    assign a = 8'(3);
  end
  assign q = 0;
endmodule
