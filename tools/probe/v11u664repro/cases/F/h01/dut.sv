function automatic logic f(input signed b);
  return b;
endfunction
module dut(output logic y);
  localparam logic L = f(1'b1);
  assign y = L;
endmodule
