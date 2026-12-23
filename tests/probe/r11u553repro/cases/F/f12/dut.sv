// bit-select read of a local returned (1 bit)
module dut (output logic y);
  function automatic logic f(int unsigned v);
    logic [7:0] t;
    t = v;
    return t[5];
  endfunction
  assign y = f(8'h20);
endmodule
