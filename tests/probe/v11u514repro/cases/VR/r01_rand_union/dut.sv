typedef union packed { logic [3:0] a; logic [3:0] b; } u_t;
class C;
  rand u_t u;
  typedef struct { rand bit [3:0] x; randc bit [1:0] y; } s_t;
  rand s_t s;
endclass
module top;
  C c;
endmodule
