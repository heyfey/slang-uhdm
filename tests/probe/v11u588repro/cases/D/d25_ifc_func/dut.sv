interface ifc;
int arr[4];
function int f(); int t = 0; foreach (arr[i]) t += i; return t; endfunction
endinterface
module top;
ifc u();
int s;
initial s = u.f();
endmodule
