// pass 573 verifier grid d25_local_idx_partsel: indexed part-select of a local under !=
module dut (output logic [31:0] o);
  localparam bit [31:0] SUB = 513;
  function automatic int f(bit [31:0] a);
    int acc = 0;
    bit [31:0] b;
    b = a;
    for (int i = 0; i < 4; ++i) acc += (b[i*8 +: 8] != 0) ? 1 : 0;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
