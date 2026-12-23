module m #(parameter int unsigned N = 0, parameter int unsigned W = f(N)) (output logic [W-1:0] o);
  function automatic int unsigned f (input int unsigned n);
    return 32'd1;
  endfunction
  assign o = '0;
endmodule
module dut (output logic o);
  m u (.o);
endmodule
