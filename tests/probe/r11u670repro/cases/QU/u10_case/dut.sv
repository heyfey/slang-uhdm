int q[$];
int n;
function automatic void f(int a);
  int b = q.size();
  case (b)
    0: n = 1;
    default: n = 2;
  endcase
endfunction
module top;
  initial f(1);
endmodule
