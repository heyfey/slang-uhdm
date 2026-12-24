module sub #(parameter int P = 'sb0) ();
endmodule
module top;
  if (1) begin : g
    sub u();
  end
endmodule
