module m;
  if (1) begin : g
    logic [7:0] v = 'b1z;
  end
endmodule
module top;
  m u1 ();
  m u2 ();
endmodule
