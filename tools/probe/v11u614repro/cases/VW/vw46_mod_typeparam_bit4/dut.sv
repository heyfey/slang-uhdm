module top #(type T = bit [3:0]) (output int y);
  function int f(T dg);
    return dg + 1;
  endfunction
  assign y = f(17);
endmodule
