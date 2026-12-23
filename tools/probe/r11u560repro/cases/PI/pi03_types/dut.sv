// variable kinds of a package imported at file scope
package p;
  typedef logic [7:0] T;
  typedef enum logic [1:0] {A, B} E;
  typedef struct packed { logic [3:0] f; } S;
  class C; endclass
  logic [3:0] a;
  bit b;
  byte c;
  string s;
  real r;
  T t;
  E e;
  S st;
  C h;
  integer i;
endpackage
import p::*;
module top; endmodule
