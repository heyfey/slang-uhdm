module top;
int a[4];
int s;
function automatic int f(int x, int y);
  return x + y;
endfunction
initial foreach (a[i]) s = f(.y(i), .x(1));
endmodule
