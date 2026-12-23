module dut (output logic [15:0] o);
  function automatic bit [3:0][15:0] mk(int n);
    bit [3:0][15:0] l;
    l = '0;
    for (int i = 0; i < 4; i++) l[i] = 16'(n + i);
    return l;
  endfunction
  localparam bit [3:0][15:0] P = mk(3);
  assign o = P[2];
endmodule
