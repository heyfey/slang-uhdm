function automatic integer f(input signed b);
  return 2;
endfunction
module dut(output logic [f(1'b1):0] y);
endmodule
