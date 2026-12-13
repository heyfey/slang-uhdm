module dut(input logic a, input logic b, output logic y);
  function automatic logic f(input logic x, input logic z);
    logic st [2];
    logic acc;
    logic matched;
    st[0] = 1'b1;
    st[1] = 1'b0;
    acc = st[0] ^ st[1];
    matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  assign y = f(a, b);
endmodule
