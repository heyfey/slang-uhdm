module dut (input logic a, input logic b, output logic o);
  function automatic logic f(input logic a, input logic b);
    if (a) return b;
    else return 1'b0;
  endfunction
  assign o = f(a, b);
endmodule
