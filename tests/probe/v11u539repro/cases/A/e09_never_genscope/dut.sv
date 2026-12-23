// loop that never runs, generate-scope fold
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 6;
    for (int i = 0; i < 0; i++) t = t + 1;
    return t;
  endfunction
  if (1) begin : g
    assign y = f(1);
  end
endmodule
