package p;
typedef enum logic [1:0] {A0, A1} w_t;
endpackage
import p::w_t;
module top(input w_t a, output b);
  assign b = a;
endmodule
