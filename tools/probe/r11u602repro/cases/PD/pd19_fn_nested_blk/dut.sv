module top(output int o);
  function automatic int f(input int k);
    begin : b
      reg [3:0] la [1:-1];
      la[0] = 1;
      return k + la[0];
    end
  endfunction
  assign o = f(0);
endmodule
