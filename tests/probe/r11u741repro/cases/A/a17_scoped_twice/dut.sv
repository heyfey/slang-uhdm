package p;
class C #(parameter w = 1);
  bit [w-1:0] x;
endclass
endpackage
typedef p::C#(8) X;
typedef p::C#(16) Y;
