package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
module top;
  int k;
  bit b;
  int arr[4];
  int arr2[4][4];
  initial begin
    k = arr[p::BLUE];
  end
endmodule
