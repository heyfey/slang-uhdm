module dut (input logic [31:0] i, output logic [15:0] o);
  function automatic logic [15:0] dec(input logic [31:0] instr);
    logic [15:0] r;
    r[3:0] = instr[3:0];
    r[15:4] = 12'h0;
    if (r == 16'h1) return 16'hffff;
    return r;
  endfunction
  assign o = dec(i);
endmodule
