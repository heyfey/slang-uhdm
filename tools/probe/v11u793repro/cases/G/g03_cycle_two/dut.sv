typedef class cb;
class ca #(type T = int);
  T v;
  cb #(T) peer;
endclass
class cb #(type T = int);
  ca #(T) back;
endclass
module top;
  ca #(byte) a;
endmodule
