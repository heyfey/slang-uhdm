`define F foo
`define G `F (a, b)
module dut(input logic a, input logic b, output logic y);
  function automatic logic foo(input logic x, input logic z);
    return x & z;
  endfunction
  assign y = `G;
  logic late;
  assign late = a;
endmodule
