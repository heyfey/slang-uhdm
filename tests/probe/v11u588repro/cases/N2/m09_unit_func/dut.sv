function int i(); return 1; endfunction
module top;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
