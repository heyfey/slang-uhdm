module top;
int arr[4];
int s;
function int f(); typedef int i; int t = 0; foreach (arr[i]) t += i; return t; endfunction
initial s = f();
endmodule
