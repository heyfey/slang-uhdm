`define PK package z; parameter int Z = 1; endpackage

`PK
package a;
  parameter int A = 2;
endpackage

module t (output int w);
  assign w = z::Z + a::A;
endmodule
