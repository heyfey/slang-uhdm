typedef logic [7:0] T;
module dut(input T [3:0] d, output logic [7:0] y);
  function automatic logic [7:0] f();
    f = '0;
    foreach (d[i]) f ^= d[i];
  endfunction
  always_comb y = f();
endmodule
