package b;
  function automatic int g();
    return 7;
  endfunction
endpackage
package a;
  function automatic logic [3:0] g();
    return 4'd2;
  endfunction
  function automatic int h();
    return b::g();
  endfunction
endpackage
module dut(output int o, output logic [3:0] q);
  assign o = a::h();
  assign q = a::g();
endmodule
