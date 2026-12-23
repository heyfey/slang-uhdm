package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
task automatic ut();
  int k;
  bit b;
  int arr[4];
  int arr2[4][4];
  assume (p::GREEN);
endtask
module top;
  initial ut();
endmodule
