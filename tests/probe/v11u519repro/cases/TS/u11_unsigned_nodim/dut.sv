module dut(input logic x, output logic id);
  function f;
    input unsigned a;
    f = a;
  endfunction
  always_comb id = f(x);
endmodule
