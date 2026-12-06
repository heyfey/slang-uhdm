module top;
int arr[4];
int s;
function int f(int a); return a; endfunction
initial foreach (arr[i]) s = f(i);
endmodule
