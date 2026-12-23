package p;
  typedef logic [8-1:0] T;
endpackage
module m(input p::T [1:0] a, output logic o);
  assign o = a[0][0];
endmodule
module top;
  logic o;
  m u(.a(16'd1), .o(o));
endmodule
