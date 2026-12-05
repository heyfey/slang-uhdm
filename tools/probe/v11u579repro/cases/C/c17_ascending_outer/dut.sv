module dut (output logic [15:0] o);
  function automatic bit [0:1][15:0] mk(int n);
    bit [0:1][15:0] l;
    l = '0;
    l[0] = 16'(n);
    return l;
  endfunction
  localparam bit [0:1][15:0] P = mk(3);
  assign o = P[0];
endmodule
