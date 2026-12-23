module dut (output logic q);
  function automatic logic [7:0] f(input int unsigned s);
    localparam int unsigned K = 3;
    return 8'(K + s);
  endfunction
  localparam logic [7:0] P = f(1);
  assign q = P[2];
endmodule
