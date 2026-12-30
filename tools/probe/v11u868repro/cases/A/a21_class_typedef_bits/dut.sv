package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
class C; typedef logic [4:0] t5; endclass
module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [4:0] i, output logic [4:0] o);
  m u[$bits(C::t5)-1:0] (.i(i), .o(o));
endmodule
