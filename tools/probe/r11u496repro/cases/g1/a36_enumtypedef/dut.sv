package p1;
  typedef enum logic [3:0] { A = 4'h5, B = 4'h6 } e_t;
  typedef e_t e2_t;
  parameter logic [1:0] C0 = 2'b01;
  parameter e2_t X = e2_t'({C0, C0});
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
