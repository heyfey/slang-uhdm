// pass 573 verifier grid c19_while: formal select under != in a while loop
module dut (output logic [31:0] o);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    int i = 0;
    while (i < 4) begin
      if (a[i] != 0) acc++;
      i++;
    end
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
