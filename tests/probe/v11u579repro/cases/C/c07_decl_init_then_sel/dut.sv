module dut (output logic [15:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l = {16'hBEEF, 16'hCAFE};
    l[0] = 16'(n);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(2);
  assign o = P[1];
endmodule
