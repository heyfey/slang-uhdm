// out-of-body task and function definitions among $unit subroutines
function int free1(int a); return a; endfunction
class c;
  int x;
  extern function int f(int a);
  extern task t(int a);
endclass
task c::t(int a); x = a; endtask
function int free2(int a); return a; endfunction
function int c::f(int a); return a + x; endfunction
module top; c o; endmodule
