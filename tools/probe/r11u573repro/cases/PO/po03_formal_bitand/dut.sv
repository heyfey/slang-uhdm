// pass 573 grid PO/po03_formal_bitand: a select of the formal under a bitwise and
module dut (output logic [31:0] o, output logic [31:0] w);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += 32'(a[i] & 8'h3);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
  assign v = '0;
  assign o = f(SUB);
  assign w = P;
endmodule
