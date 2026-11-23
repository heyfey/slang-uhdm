module dut(output logic [7:0] y);
  function automatic int f(input int x);
    return x + 1;
  endfunction
  localparam int P = f(3);
  logic [P-1:0] v;
  assign v = '1;
  assign y = v;
endmodule
