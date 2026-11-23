module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    return 8'd5;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
