`define BUMP(V) V++;
package p;
class c;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    for (int i = 0; i < 2; i++) begin int cur; `BUMP(cur) end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
