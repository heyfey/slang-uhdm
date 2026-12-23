function automatic logic [4:0] f(input int x);
  f = x + 1;
endfunction
module dut(output logic [7:0] y);
  localparam P = f(3);
  assign y = P;
endmodule
