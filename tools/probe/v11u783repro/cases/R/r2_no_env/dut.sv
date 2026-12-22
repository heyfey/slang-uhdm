package up;
  typedef int unsigned cnt_t;
  class q #(type T = int);
    T item;
  endclass
  q#(int) qi = new;
  q#(cnt_t) qc = new;
  q#(logic [7:0]) qv = new;
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      q#(cnt_t) lc;
      q#(longint) ll;
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module leaf;
  import up::*;
  comp c;
  initial c = new;
endmodule
module top;
  import ap::*;
  leaf u();
endmodule
