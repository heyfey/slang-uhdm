class B;
  int x;
endclass
class D extends B;
  int y;
endclass
typedef D Dd;
typedef B Bb;
typedef Bb Cc;
typedef Cc Aa;
typedef D Da;
module top (output logic o);
  assign o = 1'b0;
endmodule
