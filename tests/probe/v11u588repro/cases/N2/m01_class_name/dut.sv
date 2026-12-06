module top;
class i; endclass
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
