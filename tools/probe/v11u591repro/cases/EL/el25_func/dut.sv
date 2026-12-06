module dut(output logic o);
  function automatic real f();
    real a [2] = '{4'h1, 4'h2};
    return a[0];
  endfunction
  assign o = f() > 0;
endmodule
