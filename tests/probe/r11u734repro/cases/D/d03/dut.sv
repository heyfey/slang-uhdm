module top (output logic [31:0] o);
  export "DPI-C" function f;
  function automatic int f(output bit [7:0] val);
    return 0;
  endfunction
  assign o = '1;
endmodule
