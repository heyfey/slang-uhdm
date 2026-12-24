package pk;
function automatic int f(inout int i); int arr[4]; int s; foreach (arr[i]) s = s + i; return s; endfunction
endpackage
module top; int y; int x; initial x = pk::f(y); endmodule
