module top();
  function automatic int f(input int v); return (v > 3) ? 7 : 3; endfunction
  wire [f(5):0] a;
  wire [f(1):0] b;
endmodule
