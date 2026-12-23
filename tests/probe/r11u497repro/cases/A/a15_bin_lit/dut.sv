module dut(input logic a, output logic y);
  function automatic logic f(logic x);
    logic t;
    t = 1'b1;
    return t & x;
  endfunction
  assign y = f(a);
endmodule
