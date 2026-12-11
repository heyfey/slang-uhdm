class C;
  extern function int f(int n);
endclass
function int C::f(int n);
  int k;
  int a [4];
  k = 0;
  ++k;
  --n;
  foreach (a[i]) begin
    if (a[i] > n) k++;
  end
  while (n > 0) begin
    if (k < n) begin
      k++;
    end else if (k == n) begin
      n--;
    end
    n--;
  end
  return (k > 0) ? k : n;
endfunction
module top;
  C c;
endmodule
