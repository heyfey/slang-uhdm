interface ifc;
  export "DPI-C" function f;
  function automatic int f();
    return 5;
  endfunction
endinterface
module dut (output logic [31:0] o);
  ifc i ();
  assign o = 1;
endmodule
