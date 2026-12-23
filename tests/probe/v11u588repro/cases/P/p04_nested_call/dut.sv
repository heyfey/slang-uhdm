module top;
int arr[4];
int s;
function int f(int a); return a; endfunction
function int g(int a); return a + 1; endfunction
initial foreach (arr[i]) s = f(g(i));
endmodule
