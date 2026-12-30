package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
interface ifc2; logic v; endinterface
interface ifc(input logic i);
  typedef logic [2:0] t3;
  if (1) begin : g
    ifc2 u[$bits(t3)] ();
  end
endinterface
module top(input logic i, output logic o);
  ifc x(.i(i));
  assign o = i;
endmodule
