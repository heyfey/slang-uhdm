package p;
  typedef logic [3:0][1:0] t;
  parameter t P = {8'h1e};
endpackage
module sub #(parameter logic [3:0][1:0] S = 0) (output logic [7:0] o);
  assign o = S;
endmodule
module dut import p::*; (output logic [7:0] o);
  sub #(.S(P)) u (.o(o));
endmodule
