interface bus;
  localparam int A = 1, B = 0;
  localparam int P = A -> B;
  int o;
  assign o = P;
endinterface
module top(output int o);
  bus b();
  assign o = b.o;
endmodule
