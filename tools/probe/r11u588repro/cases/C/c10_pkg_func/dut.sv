package p;
int arr[4];
function int f(); int s; foreach (arr[i]) s = s + i; return s; endfunction
endpackage
module top;
import p::*;
endmodule
