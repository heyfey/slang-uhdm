module top;
  if (1) begin : g
    function automatic logic [3:0] f;
      input logic [3:0] a;
      reg [$bits(a)-1:0] v;
      v = a;
      f = v;
    endfunction
  end
endmodule
