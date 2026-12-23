module dut (output logic [7:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[0] = 16'(n);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(1027);
  assign o = P[0];
endmodule
