package pk;
function automatic int f(); int arr[4]; int s; int i; foreach (arr[i]) begin s = s + i; s = s * i; end return s; endfunction
endpackage
module top; int x = pk::f(); endmodule
