function int u1(); return 1; endfunction
class A;
  extern task ta();
  extern function int fa();
endclass
class B;
  extern task tb(int i);
endclass
task B::tb(int i); endtask
task u2(); endtask
function int A::fa(); return 2; endfunction
task A::ta(); endtask
function int u3(); return 3; endfunction
module top;
  A a; B b;
  int r;
  initial begin a = new; b = new; a.ta(); b.tb(1); u2(); r = a.fa() + u1() + u3(); end
endmodule
