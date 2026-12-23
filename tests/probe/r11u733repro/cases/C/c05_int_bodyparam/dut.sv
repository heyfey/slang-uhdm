module dut (output logic [3:0] q);
  function automatic int unsigned f(input int unsigned s);
    localparam int unsigned K = 3;
    return (K + s) % 4;
  endfunction
  localparam int unsigned P = f(1);
  assign q = P;
endmodule
