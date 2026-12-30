package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
interface ifc2; logic v; endinterface
interface ifc(input logic i);
  for (genvar k = 0; k < 2; k++) begin : g
    ifc2 u[$bits(pkg::st_t)] ();
  end
endinterface
module top(input logic i, output logic o);
  ifc x(.i(i));
  assign o = i;
endmodule
