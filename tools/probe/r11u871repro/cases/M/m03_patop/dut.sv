// PatAssignOp: an untyped localparam that selects an element of an int array.
module top;
  localparam N = 2;
  localparam int A [N:0] = '{10 + 20, 20, 0};
  localparam B = A[N];
endmodule
