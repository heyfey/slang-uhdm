// pass 564 grid A a16_case: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [3:0] w);
  always_comb begin
    case (type(a))
      type(logic [5:0]): w = 4'h1;
      default: w = 4'h2;
    endcase
  end
endmodule
