package p;
  parameter logic [7:0] W = 8'hA5;
  class c;
    function void f(logic [2:0] a = W[2:0]);
    endfunction
  endclass
endpackage
module top;
endmodule
