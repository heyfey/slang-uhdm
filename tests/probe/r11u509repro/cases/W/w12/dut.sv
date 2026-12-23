// r11u509 W/w12: size cast by a value parameter (pass 506 laws)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(w_p, v_p = 2) (input clk, output logic [w_p-1:0] o);
  always_ff @(posedge clk) o <= o + w_p'(v_p);
endmodule
module top; dut #(.w_p(5)) u(.clk(), .o()); endmodule
