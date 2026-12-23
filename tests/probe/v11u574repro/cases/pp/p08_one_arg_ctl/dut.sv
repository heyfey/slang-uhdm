`define F foo
module dut(input logic a, output logic y);
  function automatic logic foo(input logic x);
    return ~x;
  endfunction
  assign y = `F (a);
  logic late;
  assign late = a;
endmodule
