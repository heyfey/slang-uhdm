// § genPkgStructWire525 (residue, tools/probe/r11u525repro/README.md)
package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  if (1) begin : gb
    p::ta r;
    assign r = x;
    assign y = r;
  end
endmodule
