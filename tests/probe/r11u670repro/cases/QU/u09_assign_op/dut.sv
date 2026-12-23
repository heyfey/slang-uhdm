int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  n = b + 1;
endfunction
module top;
  initial f(1);
endmodule
