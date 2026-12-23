module dut(input logic x, output logic id);
  function ident;
    input signed a;
    ident = a;
  endfunction
  always_comb id = ident(x);
endmodule
