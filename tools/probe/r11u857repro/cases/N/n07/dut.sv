interface ifc (input c);
  logic [3:0] v;
  logic s;
  modport TB (input s);
endinterface
module top(input logic a, output logic z);
  assign z = a;
endmodule
