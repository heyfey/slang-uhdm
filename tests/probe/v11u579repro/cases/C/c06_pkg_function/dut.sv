package pk;
  function automatic bit [3:0][7:0] mk(int n);
    bit [3:0][7:0] l;
    l = 32'h01020304;
    l[2] = 8'(n);
    return l;
  endfunction
endpackage
module dut (output logic [7:0] o);
  localparam bit [3:0][7:0] P = pk::mk(9);
  assign o = P[3];
endmodule
