module dut(input logic a, b, output logic z);
  function automatic logic f(logic x); return ~x; endfunction
  always_comb begin
    lbl: if (f(a)) z = b; else z = ~b;
  end
endmodule
