// § pkgStructUnpackedWire525 (residue, tools/probe/r11u525repro/README.md)
package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  p::t m [2] = '{default: '0};
  always_comb m[1] = x;
  assign y = m[1] ^ m[0];
endmodule
