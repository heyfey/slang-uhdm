`define PD parameter int X = 1; parameter int I = 3;

package p;
  parameter int X = 1; parameter int I = 3;
  parameter int J = 2;
endpackage

module t (output int w);
  assign w = p::X + p::I + p::J;
endmodule
