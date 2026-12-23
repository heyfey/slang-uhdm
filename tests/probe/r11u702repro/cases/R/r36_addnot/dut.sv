module dut(input logic [1:0] a, input logic b, output logic y);
  function automatic logic f(input logic [1:0] x, input logic z);
    logic acc = z + ~z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  assign y = f(a, b);
endmodule
