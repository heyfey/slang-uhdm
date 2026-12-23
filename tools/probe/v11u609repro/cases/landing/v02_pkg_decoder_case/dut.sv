package dec_pkg;
  function automatic logic [15:0] decode(input logic [31:0] instr_i);
    logic [31:0] instr;
    logic [15:0] res;
    instr = instr_i;
    instr[1:0] = 2'b11;
    res = 16'h0;
    unique case (instr)
      32'h3: res = 16'h1;
      default: res = instr[15:0];
    endcase
    return res;
  endfunction
endpackage
module dut (input logic [31:0] i, output logic [15:0] o);
  assign o = dec_pkg::decode(i);
endmodule
