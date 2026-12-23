interface ifc(input int x);
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endinterface
module top;
int v;
ifc u(v);
endmodule
