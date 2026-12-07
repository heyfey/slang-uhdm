package dec_pkg;
  function automatic logic [15:0] decode(input logic [31:0] instr_i, input logic en);
    logic [31:0] instr;
    logic [15:0] res;
    instr = instr_i;
    res = 16'h0;
    if (en) begin
      instr[1:0] = 2'b11;
      unique case (instr)
        32'h3: res = 16'h1;
        default: res = instr[15:0];
      endcase
    end
    return res;
  endfunction
endpackage
module dut (input logic [31:0] i, input logic en, output logic [15:0] o);
  assign o = dec_pkg::decode(i, en);
endmodule
