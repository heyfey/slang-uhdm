package up;
  typedef logic signed [63:0] it_t;
  class q #(type T=int, type U=int);
  endclass
  class r #(int W=1);
  endclass
  class comp;
    extern function new();
  endclass
  typedef q#(it_t) qt_t;
  function comp::new();
    bit f;
    do begin
      begin
        q#(it_t) tr;
        f = 1;
      end
    end while (!f);
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
