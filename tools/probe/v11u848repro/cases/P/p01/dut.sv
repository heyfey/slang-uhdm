// v848 grid P: a net \a.b  beside an instance a with a net b
module sub(output logic b);
  assign b = 1'b1;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub a (.b());
  wire \a.b ;
  assign \a.b = i;
  assign o = \a.b ;
  assign o2 = a.b;
endmodule
