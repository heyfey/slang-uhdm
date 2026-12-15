module m (output logic [1:0] q);
  typedef logic [4:0] v_t;
  if (1) begin : g
    localparam v_t C = 5'd3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
