package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
function automatic S [1:0] f2();
  return '0;
endfunction
module top(output S [1:0] o);
  assign o = f2();
endmodule
