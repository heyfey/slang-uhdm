int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  while (b != 0) b--;
endfunction
module top;
  initial f(1);
endmodule
