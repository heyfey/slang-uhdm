package p;
  export "DPI-C" function f;
  function automatic int f(output bit [7:0] val);
    return 0;
  endfunction
endpackage
module top (output logic [31:0] o);
  assign o = '1;
endmodule
