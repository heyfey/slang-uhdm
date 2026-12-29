interface ifc (input c);
  logic [3:0] v;
  logic s;
endinterface
module top(input a, output z);
  ifc u(.c(a));
  assign z = a;
endmodule
