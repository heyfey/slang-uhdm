module t;
  typedef struct packed { logic [1:0] a; } st_t;
  import "DPI-C" function void f(input bit [7:0] b []);
endmodule
