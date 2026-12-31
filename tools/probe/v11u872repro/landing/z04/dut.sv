interface bus;
  logic v;
endinterface
module top;
  bus b();
  initial b.v = 1'b0;
endmodule
interface bus;
  logic [1:0] w;
endinterface
module top;
  logic z;
endmodule
