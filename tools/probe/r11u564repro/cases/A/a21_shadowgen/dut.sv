// pass 564 grid A a21_shadowgen: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [3:0] w, output logic [3:0] v);
  if (1) begin : g
    logic [2:0] a;
    if (type(a) == type(logic [5:0])) begin : g_in
      assign w = 4'h1;
    end else begin : g_out
      assign w = 4'h2;
    end
  end
  assign v = 4'h0;
endmodule
