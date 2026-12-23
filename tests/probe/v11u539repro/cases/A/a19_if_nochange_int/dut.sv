// unmodelled if whose arm is not taken: the local keeps its literal
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 3;
    if (t == 4) t = 9;
    return t;
  endfunction
  assign y = f(1);
endmodule
