package p;
  int tab[4];
  function automatic int sum();
    int arr[4];
    int acc;
    acc = 0;
    foreach (arr[a]) arr[a] = a;
    foreach (arr[w]) acc = acc + arr[w];
    foreach (tab[v]) begin
      tab[v] = acc;
      acc = acc + tab[v] + v;
    end
    return acc;
  endfunction
  class c;
    int m[3];
    function void clr();
      foreach (m[a]) m[a] = 0;
    endfunction
  endclass
endpackage
import p::*;
module leaf(input [3:0] a, output [3:0] y);
  assign y = a;
endmodule
interface ifc(input [3:0] v);
  logic [3:0] z;
endinterface
module top;
  logic [3:0] w;
  logic [3:0] y;
  int v;
  c h = new;
  leaf u(.a(w), .y(y));
  ifc i(.v(w));
  initial v = sum();
endmodule
