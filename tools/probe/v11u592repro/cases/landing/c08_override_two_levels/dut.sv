module leaf #(parameter R = 1) ();
  real x;
  initial x = R;
endmodule
module mid #(parameter Q = 3) ();
  leaf #(.R(Q)) l();
endmodule
module top;
  mid #(.Q(2.5)) m();
endmodule
