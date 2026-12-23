int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  do b--; while (b != 0);
endfunction
module top;
  initial f(1);
endmodule
