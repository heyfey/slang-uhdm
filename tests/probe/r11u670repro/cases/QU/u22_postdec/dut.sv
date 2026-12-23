int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  b--;
endfunction
module top;
  initial f(1);
endmodule
