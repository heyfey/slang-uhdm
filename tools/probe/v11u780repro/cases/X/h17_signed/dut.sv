module top (output logic signed [31:0] o);
  if (1) begin : gq
    logic signed [31:0] w;
    assign w = -32'sd9 ^ 32'sd5;
    assign o = w;
  end
endmodule
