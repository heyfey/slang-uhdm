package p;
  typedef logic [8-1:0] T;
endpackage
module m(input p::T a, input p::T b, output logic o);
  assign o = a[0] ^ b[0];
endmodule
module top;
  logic o;
  m u(.a(8'd1), .b(8'd2), .o(o));
endmodule
