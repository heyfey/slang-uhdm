int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  if (b != 0) n = 1;
  else n = 2;
endfunction
module top;
  initial f(1);
endmodule
