interface ifc (input c);
  logic [3:0] v;
  logic s;
endinterface
module top(a, z);
  input a;
  output reg z;
  always @(*) z = a;
endmodule
