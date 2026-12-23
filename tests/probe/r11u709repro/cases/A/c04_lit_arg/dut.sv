package pk;
  function automatic int unsigned f (input int unsigned n);
    if (n > 32'd1) return unsigned'($clog2(n));
    else return 32'd1;
  endfunction
endpackage
module m #(parameter int unsigned W = pk::f(0)) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module dut (output logic o);
  m u (.o);
endmodule
