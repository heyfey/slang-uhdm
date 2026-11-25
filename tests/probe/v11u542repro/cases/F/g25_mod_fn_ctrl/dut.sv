module dut (input logic a, input logic b, output logic o);
  function automatic logic f(input logic x, input logic y);
    if (x) return y;
    else if (y) return x;
    return 1'b0;
  endfunction
  assign o = f(a, b);
endmodule
