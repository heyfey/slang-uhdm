// pass 573 verifier grid c10_ternarm: formal select in a ternary arm
module dut (output logic [31:0] o);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += (i > 1) ? 0 : 32'(a[i]);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
