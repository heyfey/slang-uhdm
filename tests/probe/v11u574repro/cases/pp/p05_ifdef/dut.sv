`define F foo
`define ON
module dut(input logic a, input logic b, output logic y);
  function automatic logic foo(input logic x, input logic z);
    return x | z;
  endfunction
`ifdef ON
  assign y = `F (a, b);
`else
  assign y = `F (b, a);
`endif
  logic late;
  assign late = a;
endmodule
