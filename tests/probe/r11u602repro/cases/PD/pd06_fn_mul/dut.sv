module top #(parameter int N = 2)(output int o);
  function automatic int f(input int k);
    reg [3:0] la [2*1:0];
    la[0] = 1;
    return k;
  endfunction
  assign o = f(0);
endmodule
