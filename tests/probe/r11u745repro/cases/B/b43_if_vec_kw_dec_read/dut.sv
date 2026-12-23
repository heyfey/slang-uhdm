module m (output logic [4:0] q);
  if (1) begin : g
    localparam logic [4:0] C = 5'd3;
    assign q = C;
  end
endmodule
module top(output logic [4:0] q);
  m u(.q(q));
endmodule
