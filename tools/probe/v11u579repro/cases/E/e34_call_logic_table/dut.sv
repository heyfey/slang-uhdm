module dut (output logic [7:0] o);
  function automatic logic [3:0][7:0] mk(int n);
    return {8'(n), 8'h2, 8'h3, 8'h4};
  endfunction
  localparam logic [3:0][7:0] P = mk(1);
  assign o = P[3];
endmodule
