module dut(output logic [63:0] c);
  function automatic logic [63:0] f();
    return {1, 2};
  endfunction
  assign c = f();
endmodule
