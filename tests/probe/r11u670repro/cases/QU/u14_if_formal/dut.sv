int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  if (a != 0) q.delete();
endfunction
module top;
  initial f(1);
endmodule
