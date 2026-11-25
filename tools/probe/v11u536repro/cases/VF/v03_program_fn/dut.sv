program prg(input logic [3:0] a);
  function automatic int f(int x);
    localparam int K = 5;
    int r;
    r = x * K;
    return r;
  endfunction
  initial $display(f(a));
endprogram
module top; logic [3:0] a; prg p(a); endmodule
