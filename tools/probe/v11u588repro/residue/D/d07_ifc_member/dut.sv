interface ifc;
int arr[4];
endinterface
module top;
int s;
ifc u();
initial foreach (u.arr[i]) s = s + i;
endmodule
