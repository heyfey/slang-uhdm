module dut (output logic [31:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[0] = 16'(n);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(2);
  assign o[15:0] = P[0];
  assign o[31:16] = P[1];
endmodule
