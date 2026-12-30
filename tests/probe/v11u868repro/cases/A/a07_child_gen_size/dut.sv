package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module m(input logic i, output logic o); assign o = i; endmodule
module c(input logic [5:0] i, output logic [5:0] o);
  if (1) begin : g
    m u[$bits(pkg::st_t)] (.i(i), .o(o));
  end
endmodule
module top(input logic [5:0] i, output logic [5:0] o);
  c x(.i(i), .o(o));
endmodule
