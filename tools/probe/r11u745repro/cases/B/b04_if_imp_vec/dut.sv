package p;
  typedef logic [4:0] pa_t;
endpackage
module m import p::*; (output logic [1:0] q);
  if (1) begin : g
    localparam pa_t C = 5'd3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
