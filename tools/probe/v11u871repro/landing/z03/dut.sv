// landing 871 z03: a conditional whose taken arm is a parameter, in two instances, one overridden
module sub ();
  parameter SEL = 1;
  parameter [7:0] X = 8'h17;
  parameter Y = 12'd9;
  parameter T = SEL ? X : 7;
  parameter U = SEL ? 3 : Y;
  parameter V = (SEL == 0) ? X : Y;
endmodule
module top ();
  sub a ();
  sub #(.SEL(0)) b ();
endmodule
