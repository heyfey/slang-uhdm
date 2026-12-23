module dut #(parameter int P = 2) (output logic [3:0][7:0] w);
  function automatic logic [3:0][7:0] g();
    return '{P, 8'd1, 8'd2, 8'd3};
  endfunction
  assign w = g();
endmodule
