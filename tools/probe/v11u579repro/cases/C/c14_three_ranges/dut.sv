module dut (output logic [7:0] o);
  function automatic bit [1:0][1:0][7:0] mk(int n);
    bit [1:0][1:0][7:0] l;
    l = '0;
    l[1] = {8'(n), 8'h3};
    return l;
  endfunction
  localparam bit [1:0][1:0][7:0] P = mk(5);
  assign o = P[1];
endmodule
