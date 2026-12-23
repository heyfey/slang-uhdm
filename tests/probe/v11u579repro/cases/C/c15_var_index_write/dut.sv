module dut (output logic [15:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[n] = 16'h77;
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(1);
  assign o = P[1];
endmodule
