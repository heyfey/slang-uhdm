package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
function automatic int uf();
  int k;
  bit b;
  int arr[4];
  int arr2[4][4];
  b = k inside {[p::RED:p::BLUE]};
  return k;
endfunction
module top;
  int k0;
  initial k0 = uf();
endmodule
