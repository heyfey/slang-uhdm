int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  for (int i = 0; i < b; i++) n++;
endfunction
module top;
  initial f(1);
endmodule
