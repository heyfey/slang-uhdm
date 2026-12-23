module top(output logic [3:0] q, output logic [31:0] q2);
  if (1) begin : g
    const logic [3:0] c = 4'd3;
    const int ci = 9;
    assign q = c;
    assign q2 = ci;
  end
endmodule
