module m;
  if (1) begin : g
    wire [39:0] w = 'hA5;
  end
endmodule
module top;
  m u[1:0] ();
endmodule
