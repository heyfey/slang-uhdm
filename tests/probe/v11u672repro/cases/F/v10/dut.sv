package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [3:0] v = $bits(a);
    f = v;
  endfunction
endpackage
module top;
endmodule
