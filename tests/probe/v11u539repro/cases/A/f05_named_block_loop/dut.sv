// loop inside a named begin block
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 0;
    begin : blk
      for (int i = 0; i < 4; i++) t = t + 1;
    end
    return t;
  endfunction
  assign y = f(1);
endmodule
