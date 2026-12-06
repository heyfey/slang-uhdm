module top;
int arr[4];
int s;
function int g(int a); return a; endfunction
initial foreach (arr[i]) s = s + g(i);
endmodule
