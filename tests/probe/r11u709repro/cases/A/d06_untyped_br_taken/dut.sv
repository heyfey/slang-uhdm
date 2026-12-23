package pk;
  function automatic int unsigned f (input int unsigned n);
    if (n > 32'd1) return unsigned'($clog2(n));
    else return 32'd1;
  endfunction
endpackage
module m #(parameter int unsigned N = 0, parameter W = pk::f(N)) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module dut (output logic o);
  m #(.N(10)) u (.o()); assign o = 1'b0;
endmodule
