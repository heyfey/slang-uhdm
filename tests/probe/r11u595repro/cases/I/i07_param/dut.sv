interface class I #(type T = int);
endclass
class C #(int N = 1) implements I#(logic [N-1:0]);
endclass
module top;
  C#(4) h;
endmodule
