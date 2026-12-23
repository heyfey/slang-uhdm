package p1;
  typedef logic [1:0] n_t;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, n_t'{default:1'b1}};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
