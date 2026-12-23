// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output byte o);
  function automatic byte f();
    localparam byte P = 2'b11;
    return P;
  endfunction
  assign o = f();
endmodule
