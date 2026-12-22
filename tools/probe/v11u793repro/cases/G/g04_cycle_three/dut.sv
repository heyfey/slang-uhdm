typedef class cb;
typedef class cc;
class ca #(type T = int);
  T v;
  cb #(T) nb;
endclass
class cb #(type T = int);
  cc #(T) nc;
endclass
class cc #(type T = int);
  ca #(T) na;
endclass
module top;
  ca #(shortint) a;
endmodule
