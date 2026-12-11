package p;
  typedef logic [1:0] t;
endpackage
module top(output logic [47:0] o);
  p::t [2:0][1:0][3:0] x;
  p::t [1:0][3:0] y, z;
  p::t [0:1][0:3] w;
  p::t [1:0][1:0] v = '0;
  assign x = '0;
  assign y = '0;
  assign z = '0;
  assign w = '0;
  assign o = x ^ {32'h0, y} ^ {32'h0, z} ^ {32'h0, w} ^ {40'h0, v};
endmodule
