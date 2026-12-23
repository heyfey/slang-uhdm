`define F foo
module dut(input logic [1:0] a, input logic b, output logic y);
  function automatic logic foo(input logic [2:0] x, input logic z);
    return x[0] & z;
  endfunction
  assign y = `F ({a, b}, b);
  logic late;
  assign late = b;
endmodule
