package p;
  typedef logic [3:0] vec_t;
  parameter vec_t [1:0] Info = '{4'd2, 4'd5};
endpackage
module dut import p::*; (input logic [1:0] d, output logic x);
  assign x = Info[d[0]][0];
endmodule
