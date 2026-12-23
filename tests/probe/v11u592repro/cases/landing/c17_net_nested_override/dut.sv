module sub #(parameter int P = 5) ();
  wire [7:0] n = P;
endmodule
module top;
  sub #(.P(300)) a();
  sub b();
endmodule
