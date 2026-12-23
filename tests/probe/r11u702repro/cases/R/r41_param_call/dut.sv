module dut(input logic a, output logic y);
  function automatic logic f(input logic x, input logic z);
    logic acc = x | z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  localparam logic P = f(1'b1, 1'b0);
  assign y = a ^ P;
endmodule
