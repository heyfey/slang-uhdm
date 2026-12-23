module dut (output logic [15:0] o0, o1);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[0] = 16'(n);
    l[1] = 16'(n + 5);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(2);
  assign o0 = P[0];
  assign o1 = P[1];
endmodule
