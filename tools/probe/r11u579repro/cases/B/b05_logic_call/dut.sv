module dut (output logic [15:0] o);
  function automatic logic [1:0][15:0] mk(int n);
    logic [1:0][15:0] l;
    l = '0;
    l[0] = 16'(n);
    return l;
  endfunction
  localparam logic [1:0][15:0] P = mk(2);
  assign o = P[0];
endmodule
