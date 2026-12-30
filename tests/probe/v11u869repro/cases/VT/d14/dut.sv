class C;
  function bit f(logic [7:0] x);
    return x inside {[8'd100 +/- 8'd5]};
  endfunction
endclass
module top;
  C c;
endmodule
