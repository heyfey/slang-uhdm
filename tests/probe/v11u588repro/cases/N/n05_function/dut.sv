module top;
int arr[4];
int s;
function int i(); return 1; endfunction
initial foreach (arr[i]) s = s + i;
endmodule
