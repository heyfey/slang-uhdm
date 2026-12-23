interface ifc;
typedef int i;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endinterface
module top;
ifc u();
endmodule
