// pass 564 grid A a37_elseif: residue, see: tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [3:0] w);
  localparam int P = 0;
  if (P == 1) begin : g_p
    assign w = 4'h0;
  end else if (type(a) == type(logic [5:0])) begin : g_a
    assign w = 4'h1;
  end else begin : g_b
    assign w = 4'h2;
  end
endmodule
