// § evalStmtSkipsDisplay784 verifier grid DV: c01 with an unsized based literal actual `'h1` and an SV automatic function
module top(output wire [7:0] out);
  function automatic logic [7:0] f(input logic [1:0] a);
    logic [7:0] acc;
    for (int i = 0; i < 3; i++) begin acc = i + a; $display("x"); end
    return acc;
  endfunction
  assign out = f('h1);
endmodule
