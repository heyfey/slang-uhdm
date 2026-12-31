// K3: a package class extends a class no file declares, used by a module instantiated in a generate loop
package p;
  class c extends bar;
    int x;
  endclass
endpackage
module m;
  p::c h;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
endmodule
