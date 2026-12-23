interface ifc;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endinterface
module top;
ifc u1();
ifc u2();
endmodule
