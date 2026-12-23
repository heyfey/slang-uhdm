module top;
int arr[4];
int s;
function int f(); foreach (arr[i]) if (arr[i] == 0) return i; return -1; endfunction
initial s = f();
endmodule
