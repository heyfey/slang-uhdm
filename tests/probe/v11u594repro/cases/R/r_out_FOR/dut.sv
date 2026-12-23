package q; localparam int K = 5; endpackage
typedef struct { int x; } st;
typedef enum { E0, E1 } en;
class d; int x; function void m(); endfunction endclass
class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  localparam int W = 4;
  function int g(int v); return v; endfunction
  function void sink(int v); endfunction
  task f(output int a);
    for (int j = 0; j < 2; j++) sink(a);
  endtask
endclass
module top; endmodule
