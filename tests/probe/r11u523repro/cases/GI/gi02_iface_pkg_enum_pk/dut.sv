package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
interface fi;
  p::e_t [2:0] st;
endinterface
module top(input logic [5:0] s, output logic [1:0] o);
  fi u();
  assign u.st = s;
  assign o = u.st[1];
endmodule
