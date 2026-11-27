// variable-index bit write from a formal
module dut (output logic [7:0] y);
  function automatic logic [7:0] onehot(int unsigned k);
    logic [7:0] d;
    d = '0;
    d[k] = 1'b1;
    return d;
  endfunction
  assign y = onehot(5);
endmodule
