// pass 573 verifier grid c11_idxsel: a select whose index is a formal select
module dut (output logic [31:0] o);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    bit [7:0] t;
    t = 8'b00000110;
    for (int i = 0; i < 4; ++i) acc += 32'(t[a[i]]);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
