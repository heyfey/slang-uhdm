module m (output logic [1:0] q);
  typedef int i_t;
  if (1) begin : g
    localparam i_t C = 3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
