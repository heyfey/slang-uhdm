package p;
function automatic int f(int a[4]); int t = 0; foreach (a[i]) t += i; return t; endfunction
endpackage
module top;
int arr[4];
int s;
initial s = p::f(arr);
endmodule
