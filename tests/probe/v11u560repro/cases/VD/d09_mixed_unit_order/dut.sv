function int f1(int a); return a; endfunction
import "DPI-C" task t1();
task t2(); endtask
import "DPI-C" pure function int f2(int a);
function int f3(int a); return f2(a); endfunction
module top;
  int r;
  initial begin t1(); t2(); r = f1(1) + f3(2); end
endmodule
