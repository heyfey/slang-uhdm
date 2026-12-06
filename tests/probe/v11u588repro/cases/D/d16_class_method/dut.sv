class C;
int a[4];
function int f(); int t = 0; foreach (a[i]) t += i; return t; endfunction
endclass
module top;
int s;
initial begin C c = new; s = c.f(); end
endmodule
