class C;
  int p;
  extern function int f(int n);
endclass
function int C::f(int n);
  int k;
  k = 0;
  do begin
    k = k + 1;
    n--;
  end while (n > 0);
  case (k)
    1: k = 2;
    default: k = 3;
  endcase
  repeat (n) k++;
  return k;
endfunction
module top;
  C c;
endmodule
