package p;
  typedef logic [1:0] t;
endpackage
module top(output logic o);
  p::t [1:0][3:0] x;
  initial begin
    x = '0;
    x[0] = 8'hff;
  end
  assign o = ^x;
endmodule
