module dut (output logic [15:0] o);
  function automatic int sum(int n);
    int s = 0;
    for (int i = 0; i < n; i++) s += i;
    return s;
  endfunction
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[0] = 16'(sum(n));
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(5);
  assign o = P[0];
endmodule
