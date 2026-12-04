// pass 573 verifier grid c24_elem_bit: bit of a formal element (two indices) under !=
module dut (output logic [31:0] o);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += (a[i][0] != 0) ? 1 : 0;
    acc = acc + 1;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
