package a20_pkg;
  parameter int N = 3;
  function automatic int f(int x); return x + 1; endfunction
  parameter int A [N] = '{1, 2, 3};
  parameter int B [f(1)] = '{4, 5};
  localparam int C [$clog2(8)] = '{6, 7, 8};
  parameter logic [3:0] D [N][2] = '{'{1,2},'{3,4},'{5,6}};
endpackage
module a20_pkg_param_arr ();
  import a20_pkg::*;
  int x;
  assign x = A[0] + B[0] + C[0] + D[0][0];
endmodule
