package p;
  parameter int W = 8;
  typedef logic [W-1:0] t;
endpackage
module ch (output logic [7:0] o);
  import p::t;
  parameter t P = '0;
  assign o = P;
endmodule
module dut (output logic [7:0] o);
  ch u (.o(o));
endmodule
