package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module m(input logic i, output logic o); assign o = i; endmodule
interface ifc2; logic v; endinterface
module top(input logic i, output logic o);
  if (1) begin : g
    ifc2 u[$bits(pkg::st_t)] ();
  end
  assign o = i;
endmodule
