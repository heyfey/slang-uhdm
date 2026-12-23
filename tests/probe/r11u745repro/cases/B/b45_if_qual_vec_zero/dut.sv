package p;
  typedef logic [4:0] pa_t;
endpackage
module m (output logic [1:0] q);
  if (1) begin : g
    localparam p::pa_t C = '0;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
