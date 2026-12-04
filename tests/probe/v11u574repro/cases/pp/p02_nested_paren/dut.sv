`define F foo
module dut(input logic a, input logic b, input logic c, output logic y);
  function automatic logic foo(input logic x, input logic z);
    return x & z;
  endfunction
  assign y = `F ((a | c), foo(b, c));
  logic late;
  assign late = a;
endmodule
