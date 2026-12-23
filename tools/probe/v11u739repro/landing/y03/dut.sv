package p;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [11:0] v_t;
  parameter int PI = 7;
  parameter int unsigned PU = 9;
  parameter string PSTR = "abc";
  parameter logic [7:0] PV = 8'h5a;
  parameter v_t PT = 12'h123;
  parameter e_t PE = E1;
  parameter s_t PSS = '{a: 4'd1, b: 4'd2};
  parameter real PR = 1.5;
  parameter PN = 4;
  localparam int PL = 11;
endpackage
package q;
  parameter int QI = 3;
endpackage
import p::*;
import q::QI;
class unit_c;
  int x = PI;
  int y = PI + PL;
  string s = PSTR;
  logic [7:0] v = PV;
  function int sum();
    return PI + PU + QI + PN;
  endfunction
  function logic [11:0] t();
    return PT;
  endfunction
endclass
class unit_d;
  int z = PI;
  function int twice();
    return PI + PI;
  endfunction
endclass
function automatic int unit_fn();
  return PI + QI;
endfunction
module dut (output logic [31:0] o, output logic [7:0] w, output logic [1:0] e, output logic [7:0] s);
  unit_c c;
  unit_d d;
  initial begin
    c = new();
    d = new();
    o = c.sum() + d.twice() + unit_fn();
  end
  assign w = PV;
  assign e = PE;
  assign s = PSS;
endmodule
