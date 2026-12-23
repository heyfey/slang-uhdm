program pr;
typedef int i;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endprogram
module top;
pr p();
endmodule
