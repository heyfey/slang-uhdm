module dut (output logic [7:0] o);
  function automatic logic [7:0] f(int n);
    return 8'(n * 3);
  endfunction
  localparam logic [3:0][7:0] P = '{8'h44, f(5), 8'h22, 8'h11};
  assign o = P[1];
endmodule
