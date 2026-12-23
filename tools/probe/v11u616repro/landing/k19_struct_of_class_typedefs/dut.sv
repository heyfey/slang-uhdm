class C;
  typedef logic [3:0] N;
  typedef struct packed { N a; N b; } T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
