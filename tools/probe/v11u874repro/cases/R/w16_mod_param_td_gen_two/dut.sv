module blk #(parameter int W = 8);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    function t_t f();
      return '0;
    endfunction
  end
endmodule
module top;
  blk #(.W(8)) u0();
  blk #(.W(4)) u1();
endmodule
