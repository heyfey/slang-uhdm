module top(output int o);
  localparam int N = 2;
  function automatic int f(input int k);
    reg [3:0] la [N:0];
    la[0] = 1;
    return k + la[0];
  endfunction
  assign o = f(0);
endmodule
