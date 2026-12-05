module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  function automatic logic f();
    logic r = 1'b0;
    foreach (d[i]) r = r ^ d[i][0];
    return r;
  endfunction
  assign y = f();
endmodule
