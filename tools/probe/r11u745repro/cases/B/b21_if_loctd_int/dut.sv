module m (output logic [1:0] q);
  if (1) begin : g
    typedef int i_t;
    localparam i_t C = 3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
