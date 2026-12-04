// pass 573 verifier grid c20_untyped: po01 body, untyped localparam
module dut (output logic [31:0] o);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += ((a[i] != 0) ? 1 : 0);
    return acc;
  endfunction
  localparam P = f(SUB);
  logic [P-1:0] v;
endmodule
