package p;
  parameter int W = 4;
  typedef logic [W-1:0] t;
  parameter t On = 4'b0101;
endpackage
module sub import p::*; (input logic [3:0] a, output logic o);
  always_comb begin
    o = a == On;
  end
endmodule
module top (input logic [3:0] a, output logic o1, output logic o2, output logic o3);
  sub u1(.a, .o(o1));
  sub u2(.a, .o(o2));
  sub u3(.a, .o(o3));
endmodule
