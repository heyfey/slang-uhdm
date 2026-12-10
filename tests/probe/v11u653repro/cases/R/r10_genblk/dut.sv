module top(output logic o);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv = '0;
  if (1) begin : g
    assign o = (rv[0] == RC);
  end
endmodule
