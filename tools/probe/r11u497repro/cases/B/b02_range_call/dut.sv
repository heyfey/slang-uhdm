module dut(output logic [7:0] y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  logic [f(2):0] v;
  assign y = v;
endmodule
