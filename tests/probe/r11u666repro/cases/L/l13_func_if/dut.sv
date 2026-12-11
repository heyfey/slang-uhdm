module dut(input logic a, b, output logic z);
  function automatic logic f(logic x, logic y);
    lbl: if (x) return y; else return ~y;
  endfunction
  assign z = f(a, b);
endmodule
