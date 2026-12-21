package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
function automatic int uf();
  int k;
  bit b;
  int arr[4];
  int arr2[4][4];
  for (k = 0; k < 3; k += p::GREEN) b = 1;
  return k;
endfunction
module top;
  int k0;
  initial k0 = uf();
endmodule
