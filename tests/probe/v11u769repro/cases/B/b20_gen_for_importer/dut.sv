package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
module leaf;
  import up::*;
  comp c;
  initial c = new;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u();
  end
endmodule
