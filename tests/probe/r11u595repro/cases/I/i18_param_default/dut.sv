interface class I #(type T = int);
endclass
class C #(int N = 1) implements I;
endclass
module top;
  C#(4) h;
endmodule
