module m (input logic a);
  logic q;
  assign q = a;
endmodule
module top (input logic a, output logic o);
  m u [0:1] (.a(a));
  assign o = u[ 1 ].q;
endmodule
