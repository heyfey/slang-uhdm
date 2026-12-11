package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    f = a;
    begin
      reg [$bits(a)-1:0] v;
      v = a;
      f = v;
    end
  endfunction
endpackage
module top;
endmodule
