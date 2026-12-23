module dut (output logic [15:0] o);
  function automatic bit [2:0][15:0] mk(int n);
    bit [2:0][15:0] l;
    l = '0;
    l[1] = 16'(n);
    return l;
  endfunction
  localparam bit [2:0][15:0] P = mk(7);
  assign o = P[1];
endmodule
