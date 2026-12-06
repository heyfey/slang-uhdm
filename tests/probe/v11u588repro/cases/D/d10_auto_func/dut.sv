module top;
int arr[4];
int s;
function automatic int f(); int t = 0; foreach (arr[i]) t += i; return t; endfunction
initial s = f();
endmodule
