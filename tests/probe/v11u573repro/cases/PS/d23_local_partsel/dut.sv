// pass 573 verifier grid d23_local_partsel: part-select of a function local under !=
module dut (output logic [31:0] o);
  localparam bit [31:0] SUB = 513;
  function automatic int f(bit [31:0] a);
    int acc = 0;
    bit [31:0] b;
    b = a;
    acc = 32'(b[7:0] != 0) + 32'(b[15:8] != 0) + 1;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
