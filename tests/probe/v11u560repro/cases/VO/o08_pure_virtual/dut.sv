virtual class B;
  pure virtual task pt(int a);
  pure virtual function int pf();
  extern virtual task et();
endclass
task B::et(); endtask
class D extends B;
  extern virtual task pt(int a);
  extern virtual function int pf();
endclass
task D::pt(int a); endtask
function int D::pf(); return 1; endfunction
module top;
  D d;
  initial begin d = new; d.pt(1); d.et(); end
endmodule
