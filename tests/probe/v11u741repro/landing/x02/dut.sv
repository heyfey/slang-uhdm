typedef class B;
class A;
  B b;
endclass
class B;
  int x;
endclass
typedef B Y;
typedef B X;
typedef A W;
module top (output logic o);
  assign o = 1'b0;
endmodule
