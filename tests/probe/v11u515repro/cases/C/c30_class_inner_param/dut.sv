module dut(output logic [7:0] y);
  function automatic logic [5:0] f(input int x);
    return x + 1;
  endfunction
  class K;
    localparam P = f(3);
    int m = P;
  endclass
  localparam P = f(4);
  assign y = P;
endmodule
