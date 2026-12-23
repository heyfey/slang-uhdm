module dut(output logic [2:0] o);
  function automatic logic [2:0] f();
    logic [2:0] e;
    logic [2:0] r;
    e[0] = 1'b1;
    r = e;
    return r;
  endfunction
  assign o = f();
endmodule
