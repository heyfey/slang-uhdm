package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [5:0] i, output logic [5:0] o);
  logic [5:0] w;
  m u[$bits(w)-1:0] (.i(i), .o(o));
endmodule
