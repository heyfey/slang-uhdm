module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input integer v);
    logic [7:0] r;
    r = v + 1;
    return r;
  endfunction
  localparam P = f(2);
  assign y = P;
endmodule
