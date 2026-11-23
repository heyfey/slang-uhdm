module dut(output logic [7:0] y);
  function automatic real f(input real x);
    return x * 2.0;
  endfunction
  localparam real P = f(1.5);
  assign y = 8'd1;
endmodule
