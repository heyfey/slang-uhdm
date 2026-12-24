module sub #(parameter int P = 'sb1) ();
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.P(i)) u();
  end
  sub w();
endmodule
