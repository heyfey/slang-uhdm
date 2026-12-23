module m (output logic [1:0] q);
  if (1) begin : g
    localparam logic [4:0] C = 5'h3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
