interface ifc(input logic c);
  logic v;
endinterface
module top(input logic x);
  (* k = 1 *)
  ifc u(.c(x));
endmodule
