package p;
  typedef logic [1:0] t;
endpackage
module ch(output logic o);
  p::t [1:0][3:0] x;
  always_comb x = '0;
  assign o = ^x;
endmodule
module top(output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    ch u(.o(o[i]));
  end
endmodule
