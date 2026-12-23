module dut(input logic a, b, output logic z);
  function automatic logic f(logic x);
    lbl: return ~x;
  endfunction
  assign z = f(a);
endmodule
