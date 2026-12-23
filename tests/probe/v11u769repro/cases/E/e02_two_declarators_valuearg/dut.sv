package up;
  class r #(int W=1);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      r#(4) tr, ts;
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
