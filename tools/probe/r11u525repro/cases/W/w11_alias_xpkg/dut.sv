// § pkgStructAliasNoWire525 (residue, tools/probe/r11u525repro/README.md)
package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
package q;
  typedef p::t qa;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  q::qa v;
  q::qa w [2];
  assign v = x;
  assign w[0] = x; assign w[1] = v;
  assign y = w[1] ^ w[0];
endmodule
