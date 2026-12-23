module dut (output int q);
  function automatic int f(input int unsigned s);
    localparam int unsigned K = 3;
    return K + s;
  endfunction
  localparam int P = f(1);
  assign q = P;
endmodule
