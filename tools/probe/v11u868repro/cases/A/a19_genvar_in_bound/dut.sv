package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [5:0] i, output logic [5:0] o);
  for (genvar k = 1; k < 3; k++) begin : g
    m u[$bits(pkg::st_t)-k:0] (.i(i[0]), .o());
  end
  assign o = i;
endmodule
