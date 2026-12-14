module dut (output logic [3:0] q);
  function automatic int f(input int unsigned s);
    int a;
    a = s[1+:2];
    return a;
  endfunction
  localparam int P = f(1);
  assign q = P;
endmodule
