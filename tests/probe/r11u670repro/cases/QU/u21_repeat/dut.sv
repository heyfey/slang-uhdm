int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  repeat (b) n++;
endfunction
module top;
  initial f(1);
endmodule
